from rest_framework import serializers

from rentawi.serializers.transacation import TransactionSerializer


class WalletChargeSerializer(serializers.Serializer):
   # transactions = TransactionSerializer(many=True,)
    amount = serializers.DecimalField(max_digits=10, decimal_places=2)
   # card_id = serializers.IntegerField()
