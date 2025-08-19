import logging
from rest_framework import generics, status
from rest_framework.response import Response
from rentawi.models.cart import Cart, CartItem
from rentawi.models.order import PAYMENT_METHOD, Order, OrderItem, ORDER_STATUS
from rentawi.models.product import Product
from rentawi.models.rentperiods import RentPeriod
from rentawi.models.request import REQUEST_STATUS, UserRequest
from rentawi.models.user import Address

from rentawi.utils.notification import create_and_send_notification, create_and_send_notification_admin
from rentawi.utils.oto_pipeline import OtoPipeline


class CartPipeLine:
    def __init__(self) -> None:
        pass

    def handle_cart(self, serializer, request):
        return self.add_item_to_cart(serializer, request)

    def add_item_to_cart(self, serializer, request):
        try:
            item = Product.objects.get(
                id=serializer.validated_data["product_id"])

            user_cart = Cart.objects.get(user=request.user)
        except:
            return Response(
                "bad product id or user has no carts yet!",
                status=status.HTTP_400_BAD_REQUEST,
            )

        quantity = serializer.validated_data["quantity"]
        cart_item, created = CartItem.objects.get_or_create(item=item)
        address = Address.objects.get(
            id=int(serializer.validated_data["address"]))

        if (
            not serializer.validated_data["date_from"] >= item.available_from.date(
            )
            or not serializer.validated_data["date_to"] <= item.available_to.date()
        ):
            return Response("date unavaliable!", status=status.HTTP_400_BAD_REQUEST)

        if user_cart.items.filter(item__pk=item.pk).exists():
            cart_item.quantity += quantity
            cart_item.save()
        else:
            user_cart.items.add(cart_item)

        return self.create_order(
            request, cart_item, address, serializer, item, user_cart
        )

    def create_order(self, request, cart_item, address, serializer, item, user_cart):
        # create user order and send otp
        order_item = OrderItem.objects.create(
            item=item, quantity=cart_item.quantity, user=request.user
        )
        order = Order.objects.create(
            user=request.user,
            owner=item.owner,
            #  total=user_cart.get_cart_total(),
            total=serializer.validated_data["total"],
            total_rent_price=serializer.validated_data["total_rent_price"],
            order_status=ORDER_STATUS.pending,
            address=address,
            # 0 is credit card and stripe
            # 1 is cash on delivery
            # 2 is RENTAWI WALLET
            payment_method=PAYMENT_METHOD.STRIPE if (
                serializer.validated_data["payment"] == 0) else PAYMENT_METHOD.CASH_ON_DELIVERY
            if (
                serializer.validated_data["payment"] == 1) else PAYMENT_METHOD.RENTAWI_WALLET,

            paied=serializer.validated_data["payment"] == 0,
            date_from=serializer.validated_data["date_from"],
            date_to=serializer.validated_data["date_to"],
        )
        order.items.add(order_item)
        order.save()
        user_cart.items.all().delete()
        return self.create_rent_period(request, item, order, serializer)

    def create_rent_period(self, request, item, order, serializer):
        RentPeriod.objects.create(
            product=item,
            start_date=serializer.validated_data["date_from"],
            end_date=serializer.validated_data["date_to"],
            renter=request.user,
        )
        return self.create_request(request, item, order)

    def create_request(self, request, item, order):
        # create user request
        user_request, created = UserRequest.objects.get_or_create(
            from_user=request.user,
            to_user=item.owner,
            order=order,
            request_status=ORDER_STATUS.pending,
        )

        # create and send notification
        message = f"{user_request.from_user} order your item with name: {item.name}"
        title = f"item {item.name} ordered"
        create_and_send_notification(
            request.user, item.owner, "Order", title, message)
        create_and_send_notification_admin(title, message)

        return Response(
            f"order created successfully",
            status=status.HTTP_201_CREATED,
        )

        # # send order to oto
        # oto_pipeline = OtoPipeline()
        # return oto_pipeline.handle_order(order, request, payment_method="paid")
