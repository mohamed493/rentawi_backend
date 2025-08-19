from rest_framework import serializers

from rentawi.models import CollectMoneyRequest


class CollectMoneyRequestCreateSerializer(serializers.ModelSerializer):
    class Meta:
        model = CollectMoneyRequest
        exclude = [
            "user",
        ]
