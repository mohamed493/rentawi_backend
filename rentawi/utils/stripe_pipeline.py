import stripe
from rent import settings
from rentawi.models.order import ORDER_STATUS, PAYMENT_METHOD
from rentawi.models.stripe_info import StripeCardInfo
from django.db import transaction

from rentawi.utils.oto_pipeline import OtoPipeline

stripe.api_key = settings.STRIPE_API_KEY


class StripePipeLine:
    def __init__(self) -> None:
        pass

    def send_card_info(self, data, request):
        return self.created_payment_method(data, request)

    @transaction.atomic
    def created_payment_method(self, data, request):
        stripe_payment_method = stripe.PaymentMethod.create(
            type="card",
            card={
                "number": data["card_number"],
                "exp_month": data["exp_month"],
                "exp_year": data["exp_year"],
                "cvc": data["cvc"],
            },
        )
        payment_method = StripeCardInfo.objects.create(
            user=request.user,
            payment_method_id=stripe_payment_method["id"],
            brand=stripe_payment_method["card"]["brand"],
            exp_month=stripe_payment_method["card"]["exp_month"],
            exp_year=stripe_payment_method["card"]["exp_year"],
            last_4=stripe_payment_method["card"]["last4"],
        )
        return self.attach_payment_to_customer(stripe_payment_method, request)

    @transaction.atomic
    def attach_payment_to_customer(self, stripe_payment_method, request):
        attached_method = stripe.PaymentMethod.attach(
            stripe_payment_method["id"],
            customer=request.user.stripe_customer_id,
        )
        return attached_method, 200


class PayOrderPipeLine:
    def __init__(self) -> None:
        pass

    @transaction.atomic
    def pay_order(self, order, card, request):
        try:
            created_intent = stripe.PaymentIntent.create(
                amount=int(order.total * 100),
                currency="usd",
                customer=request.user.stripe_customer_id,
                payment_method=card.payment_method_id,
                off_session=True,
                confirm=True,
            )
            order.paied = True
            order.order_status = ORDER_STATUS.PROCESSING
            order.payment_method = PAYMENT_METHOD.STRIPE
            order.receipt_url = created_intent["charges"]["data"][0]["receipt_url"]
            order.save(
                update_fields=["order_status", "paied", "receipt_url", "payment_method"]
            )
            oto_pipeline = OtoPipeline()
            return oto_pipeline.handle_order(order, request, payment_method="paied")

        except stripe.error.CardError as e:
            err = e.error
            # Error code will be authentication_required if authentication is needed
            payment_intent_id = err.payment_intent["id"]
            payment_intent = stripe.PaymentIntent.retrieve(payment_intent_id)
            return payment_intent, 400
