
from rest_framework import serializers

from rentawi.models import Referral


class ReferralCreateSerializer(serializers.ModelSerializer):
    class Meta:
        model = Referral
        fields = ['referral_code', 'expired']


class ReferralUpdateSerializer(serializers.ModelSerializer):
    class Meta:
        model = Referral
        fields = []
