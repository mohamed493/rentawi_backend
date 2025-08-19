from rest_framework import serializers
from rentawi.models.faqs import FAQ


class FAQSerializer(serializers.ModelSerializer):
    class Meta:
        model = FAQ
        fields = "__all__"
