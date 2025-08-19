from rest_framework import serializers
from rentawi.serializers.order import OrderSerializer
from rentawi.models import UserRequest


class UserRequestSerializer(serializers.ModelSerializer):
    order = OrderSerializer()
    avg_rate = serializers.FloatField()

    class Meta:
        model = UserRequest
        fields = "__all__"


class UpdateRequestSerializer(serializers.Serializer):
    request_status = serializers.CharField()
