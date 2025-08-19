from rest_framework import serializers

from rentawi.models.rentperiods import RentPeriod

class RentPeriodSerializer(serializers.ModelSerializer):
    class Meta:
        model = RentPeriod
        fields = "__all__"
