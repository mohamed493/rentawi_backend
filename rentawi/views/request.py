import logging
from rest_framework import generics, status, serializers
from rest_framework.response import Response
from rentawi.models.product import Product
from rentawi.models.user import User
from rentawi.serializers.request import UpdateRequestSerializer, UserRequestSerializer
from rentawi.models.request import UserRequest
from django_filters.rest_framework import DjangoFilterBackend
from django.db.models.functions import Coalesce
from django.db.models import Avg
from django.db.models import FloatField

from rentawi.utils.notification import create_and_send_notification


class SentUserRequestsView(generics.ListAPIView):
    serializer_class = UserRequestSerializer
    filter_backends = [
        DjangoFilterBackend,
    ]
    filterset_fields = [
        "request_status",
    ]

    def get_queryset(self):
        logging.warning(f"==============================>{self.request.user}")
        return (
            UserRequest.objects.filter(from_user=self.request.user)

            .order_by("-created_at")
            .select_related("from_user")
        )

# get the total requests for specific user


class UserOrderCount(generics.GenericAPIView):
    def get(self, request, user_id):
        try:
            user = User.objects.get(id=user_id)
        except User.DoesNotExist:
            return Response({"error": "User not found"}, status=404)

        order_count = UserRequest.objects.filter(to_user=user).count()

        return Response({"order_count": order_count})


class ReceivedUserRequestsView(generics.ListAPIView):
    serializer_class = UserRequestSerializer
    filter_backends = [
        DjangoFilterBackend,
    ]
    filterset_fields = [
        "request_status",
    ]

    def get_queryset(self):
        logging.warning(f"==============================>{self.request.user}")
        return (
            UserRequest.objects.
            filter(to_user=self.request.user).
            annotate(avg_rate=Coalesce(Avg('from_user__rate__rate'),
                     0.0, output_field=FloatField()))
            .order_by("-created_at")
            .select_related("to_user")
        )


class UpdateRequestView(generics.GenericAPIView):
    serializer_class = UpdateRequestSerializer

    def patch(self, request, id):
        try:
            user_request = UserRequest.objects.get(id=id, )
            currentOrder = user_request.order
        except:
            return Response("Request not found", status=status.HTTP_404_NOT_FOUND)

        serializer = self.get_serializer(
            user_request, data=request.data, partial=True)
        if not serializer.is_valid():
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        request_status = serializer.validated_data["request_status"]
        user_request.request_status = request_status
        currentOrder.order_status = request_status

        user_request.save(update_fields=["request_status"])
        currentOrder.save(update_fields=["order_status"])
        message = f"order with id {user_request.order.id} updated to {request_status}"
        title = "order updated"
        create_and_send_notification(
            request.user, user_request.order.user, "Order", title, message)

        return Response(
            f"request status changed to {request_status}", status=status.HTTP_200_OK
        )
