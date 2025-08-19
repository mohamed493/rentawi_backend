from rest_framework import serializers

from rentawi.models.affiliate import Affiliate

class AffiliateSerializer(serializers.ModelSerializer):
    class Meta:
        model = Affiliate
        exclude = ('affiliater',)  # Exclude the affiliate field
