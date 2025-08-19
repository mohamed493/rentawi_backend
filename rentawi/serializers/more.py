from rest_framework import serializers
from rentawi.models.more import More


class MoreSerializer(serializers.ModelSerializer):
    class Meta:
        model = More
        fields = "__all__"
