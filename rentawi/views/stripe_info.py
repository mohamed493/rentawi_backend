import json
from rest_framework import generics, status
from rest_framework.response import Response
import stripe
from rent import settings
from rentawi.models.stripe_info import StripeCardInfo
from rentawi.serializers.stripe_info import (
    CreatePaymentSeriliazer,
    UserCardSerializer,
    PayOrderSerializer,
    CardSerializer,
)
from rentawi.utils.stripe_pipeline import StripePipeLine, PayOrderPipeLine
from rentawi.models.order import Order
import stripe


class AddUserCardView(generics.GenericAPIView):
    # serializer_class = UserCardSerializer

    # def post(self, request, *args, **kwargs):
    #     serializer = self.get_serializer(data=request.data)
    #     serializer.is_valid(raise_exception=True)
    #     stripe_pipeline = StripePipeLine()
    #     response, status_code = stripe_pipeline.send_card_info(
    #         data=serializer.data, request=request
    #     )
    #     return Response(response, status=status_code)

    {'paymentIntent': 'pi_3NZh6dDhollZ1G3B2vf8YxUL_secret_mwDEppmFYdJopJewzMs5YBmKI',
     'ephemeralKey': 'ek_test_YWNjdF8xSEp3UW5EaG9sbFoxRzNCLDMzQ0wyMzRqRjFmNmRTeFRyZWVxQkQ5YUNGOVJTT1c_00yWhTZaJD', 'customer': 'cus_OMPw6c8qfU9Jhy'}

    def post(self, request, *args, **kwargs):
        import stripe
        stripe.api_key = settings.STRIPE_API_KEY
        customer = stripe.Customer.create()
        ephemeralKey = stripe.EphemeralKey.create(
            customer='cus_OMPw6c8qfU9Jhy',
            stripe_version='2022-11-15',
        )
        import stripe

        cards = stripe.Customer.list_sources(
            'cus_OMPw6c8qfU9Jhy',
            object='card'
        )
        print(cards)
        # Print the list of cards
        for card in cards['data']:
            print('Card id:', card['id'])
            print('Brand:', card['brand'])
            print('Last 4 digits:', card['last4'])
            print('Expiration date:', str(
                card['exp_month']) + '/' + str(card['exp_year']))
        paymentIntent = stripe.PaymentIntent.create(
            amount=10000,
            currency="usd",
            automatic_payment_methods={"enabled": True},
            customer='cus_OMPw6c8qfU9Jhy',
        )
        price = stripe.Price.create(
            unit_amount=2000,
            currency="usd",
            product_data={"name": "test"},

        )

        paymentLink = stripe.PaymentLink.create(
            line_items=[
                {
                    "price": price.id,
                    "quantity": 1,
                },
            ],
        )
        # print(paymentLink)
        print({'paymentIntent': paymentIntent.client_secret,
               'ephemeralKey': ephemeralKey.secret,
               'customer': 'cus_OMPw6c8qfU9Jhy',
               })
        # return json.dumps(
        #                 {
        #                 'paymentIntent':paymentIntent.client_secret,
        #                 'ephemeralKey':ephemeralKey.secret,
        #                 'customer':customer.id,

        #                 }
        #                             )
        return Response({})


class CreatePaymentView(generics.GenericAPIView):
    serializer_class = CreatePaymentSeriliazer

    def post(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        stripe.api_key = settings.STRIPE_API_KEY
        ephemeralKey = stripe.EphemeralKey.create(
            customer=request.user.stripe_customer_id,
            stripe_version='2022-11-15',
        )
        paymentIntent = stripe.PaymentIntent.create(
            amount=serializer.validated_data["amount"],
            currency="usd",
            automatic_payment_methods={"enabled": True},
            customer=request.user.stripe_customer_id,
        )

        # print(paymentLink)
        return Response({'paymentIntent': paymentIntent.client_secret,
                         'ephemeralKey': ephemeralKey.secret,
                         'customer': request.user.stripe_customer_id,
                         })


class PayOrderView(generics.GenericAPIView):
    serializer_class = PayOrderSerializer

    def post(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        try:
            order = Order.objects.get(
                id=int(serializer.validated_data["order_id"]),
                user=request.user,
                paied=False,
            )
            card = StripeCardInfo.objects.get(
                id=int(serializer.validated_data["card_id"]), user=request.user
            )
        except:
            return Response(
                "invalid order or card id", status=status.HTTP_404_NOT_FOUND
            )
        pay_order_pipeline = PayOrderPipeLine()
        response, status_code = pay_order_pipeline.pay_order(
            order, card, request)
        return Response(response, status=status_code)


class UserCardList(generics.GenericAPIView):
    def get(self, request):
        try:
            cards = StripeCardInfo.objects.filter(user=request.user)
        except:
            return Response(
                "no available cards for this user!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = CardSerializer(
            cards, many=True, context={"request": request})
        return Response(serializer.data)
