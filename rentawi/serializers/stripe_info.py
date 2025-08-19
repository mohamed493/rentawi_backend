from rest_framework import serializers

from rentawi.models.stripe_info import StripeCardInfo


class UserCardSerializer(serializers.Serializer):
    card_number = serializers.CharField()
    exp_month = serializers.IntegerField()
    exp_year = serializers.IntegerField()
    cvc = serializers.IntegerField()


class PayOrderSerializer(serializers.Serializer):
    order_id = serializers.IntegerField()
    card_id = serializers.IntegerField()


class CardSerializer(serializers.ModelSerializer):
    class Meta:
        model = StripeCardInfo
        fields = "__all__"


class CreatePaymentSeriliazer(serializers.Serializer):
    amount = serializers.IntegerField()
