from rest_framework import serializers
from rentawi.models.chance import Chance, ChanceImage


class ChanceImageSerializer(serializers.ModelSerializer):
    class Meta:
        model = ChanceImage
        fields = "__all__"


class ChanceSerializer(serializers.ModelSerializer):
    images = serializers.SerializerMethodField()
    islike = serializers.SerializerMethodField()

    class Meta:
        model = Chance
        exclude = [
            "users",
        ]

    def get_images(self, obj):
        queryset = ChanceImage.objects.filter(
            chance=obj).select_related("chance")
        return ChanceImageSerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data

    def get_islike(self, obj):
        # Get the authenticated user from the request, if available
        user = self.context.get('request').user

        # Check if there's an authenticated user and if the user has liked this Chance
        if user and user.is_authenticated:
            return user in obj.users.all()

        return False  # Return False if there's no authenticated user


class AddChanceSerializer(serializers.ModelSerializer):
    class Meta:
        model = Chance
        exclude = [
            "users",
        ]
