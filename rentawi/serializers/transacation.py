from rest_framework import serializers

from rentawi.models.transaction import Transaction


class TransactionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Transaction
        fields = ['id', 'wallet', 'transaction_type',
                  'payment_method',  'created_at']
        read_only_fields = ['id', 'wallet', 'created_at', 'amount']


class TransactionDetailsSerializer(serializers.ModelSerializer):
    class Meta:
        model = Transaction
        fields = '__all__'
