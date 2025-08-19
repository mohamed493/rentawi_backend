import logging
from rest_framework import generics, status, serializers
from rest_framework.response import Response
from rentawi.serializers.order import (
    OrderSerializer,
    UpdateOrderPaymentMethod,
    UpdateOrderStatus,
)
from rentawi.models.order import ORDER_STATUS, Order, OrderItem
from django_filters.rest_framework import DjangoFilterBackend
from django.db import transaction

from rentawi.utils.notification import create_and_send_notification
from rentawi.utils.oto_pipeline import (
    OtoPipeline,
    cancel_order,
    order_receipt,
    track_order,
)


class UserOrdersView(generics.ListAPIView):
    serializer_class = OrderSerializer
    queryset = Order.objects.all()
    filter_backends = [
        DjangoFilterBackend,
    ]
    filterset_fields = [
        "order_status",
    ]

    # def get_queryset(self):
    #     logging.warning(f"==============================>{self.request.user}")
    #     return Order.objects.filter(user=self.request.user).order_by("-created_at")

    def get_queryset(self):
        # Log the current user for debugging purposes
        logging.warning(f"==============================>{self.request.user}")

        # Retrieve orders for the current user and annotate them with rating information
        queryset = Order.objects.filter(
            user=self.request.user).order_by("-created_at")

        # Annotate each order in the queryset with the 'has_rated_order' field
        for order in queryset:
            order.has_rated_order = order.has_user_rated_order(
                self.request.user)

        return queryset


class OrderDetailView(generics.GenericAPIView):
    serializer_class = OrderSerializer

    def get(self, request, id):
        try:
            order = Order.objects.get(id=id, user=request.user)
        except:
            return Response(
                "no available order with this id!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = OrderSerializer(order, context={"request": request})
        return Response(serializer.data)


class OrderUpdateView(generics.GenericAPIView):
    serializer_class = UpdateOrderStatus

    @transaction.atomic
    def patch(self, request, id):
        try:
            order = Order.objects.get(id=id)
        except:
            return Response("Order not found", status=status.HTTP_404_NOT_FOUND)

        serializer = self.get_serializer(
            order, data=request.data, partial=True)
        if not serializer.is_valid():
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        order_status = serializer.validated_data["status"]
        order.order_status = order_status
        order.save(update_fields=["order_status"])

        # create and send notification
        message = f"order with id {order.id} updated to {order_status}"
        title = "order updated"
        create_and_send_notification(
            request.user, order.user, "Order", title, message)
        return Response(
            f"order status changed to {order_status}", status=status.HTTP_200_OK
        )


class UpdateOrderPaymentMethodView(generics.GenericAPIView):
    serializer_class = UpdateOrderPaymentMethod

    @transaction.atomic
    def patch(self, request, id):
        try:
            order = Order.objects.get(id=id)
        except:
            return Response("Order not found", status=status.HTTP_404_NOT_FOUND)

        serializer = self.get_serializer(
            order, data=request.data, partial=True)
        if not serializer.is_valid():
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        logging.warning(
            f"===========================>{serializer.validated_data.get('payment_method')}"
        )
        payment_method = serializer.validated_data["payment_method"]
        if payment_method == "STRIPE":
            return Response(
                "user will pay with stripe", status=status.HTTP_202_ACCEPTED
            )
        elif payment_method == "CASH_ON_DELIVERY" and not order.paied:
            oto_pipeline = OtoPipeline()
            return oto_pipeline.handle_order(order, request, payment_method="cod")
        else:
            return Response(
                "Unknown Order or paied one!", status=status.HTTP_400_BAD_REQUEST
            )


class CancelOrderView(generics.GenericAPIView):
    @transaction.atomic
    def patch(self, request, id):
        try:
            order = Order.objects.get(id=id)
        except:
            return Response("Order not found", status=status.HTTP_404_NOT_FOUND)

        order.order_status = ORDER_STATUS.CANCELED

        # call cancel order from oto
        return cancel_order(order)


class TrackOrderView(generics.GenericAPIView):
    @transaction.atomic
    def patch(self, request, id):
        try:
            order = Order.objects.get(id=id)
        except:
            return Response("Order not found", status=status.HTTP_404_NOT_FOUND)

        # call track order from oto
        return track_order(order)


class OrderWebHookView(generics.GenericAPIView):
    @transaction.atomic
    def post(self, request, *args, **kwargs):
        logging.warning(
            f"=============================== order webhook: > {request.data}")
        try:
            data = request.data
            order = Order.objects.get(id=int(data["orderId"]))
            order.order_status = data["status"]
            order.save(update_fields=["order_status"])
            return Response(status=status.HTTP_200_OK)
        except:
            return Response("Order not found", status=status.HTTP_404_NOT_FOUND)


class OrderReceiptView(generics.GenericAPIView):
    @transaction.atomic
    def patch(self, request, id):
        try:
            order = Order.objects.get(id=id)
        except:
            return Response("Order not found", status=status.HTTP_404_NOT_FOUND)

        # call order receipt from oto
        return order_receipt(order)
