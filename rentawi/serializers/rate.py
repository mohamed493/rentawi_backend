from rest_framework import serializers

from rentawi.models.rate import Rate
from rentawi.serializers.user import UserSerializer


class AddRateSerializer(serializers.ModelSerializer):
    message = serializers.CharField(required=False)

    class Meta:
        model = Rate
        fields = ["product", "message", "rate", 'image', 'order']


class AddUserRateSerializer(serializers.ModelSerializer):
    message = serializers.CharField(required=False)

    class Meta:
        model = Rate
        fields = ["user", "message", "rate"]


class RateSerializer(serializers.ModelSerializer):
    creator = UserSerializer()

    class Meta:
        model = Rate
        fields = "__all__"
