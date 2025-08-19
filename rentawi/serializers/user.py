from rest_framework import serializers
from django.contrib.auth import get_user_model
from rentawi.models import Address
from django.contrib.auth.hashers import make_password
from phonenumber_field.serializerfields import PhoneNumberField

from rentawi.models.user import User


class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = get_user_model()
        fields = [
            "id",
            "email",
            "name",
            "is_active",
            "gender",
            "phone",
            "avatar",
            "allow_notifications",
            "birth_date",
            "verified"

        ]


class AddressSerializer(serializers.ModelSerializer):
    user = UserSerializer()

    class Meta:
        model = Address
        exclude = []


class AddAddressSerializer(serializers.ModelSerializer):
    class Meta:
        model = Address
        exclude = ["user"]


class CreateUserSerializer(serializers.ModelSerializer):
    class Meta:
        model = get_user_model()
        fields = ["email", "name", "gender", "phone",
                  "avatar", "password", 'birth_date']
        extra_kwargs = {"password": {"write_only": True, "min_length": 5}}

    def create(self, validated_data):
        """Create a new user with encrypted password and return it"""
        return get_user_model().objects.create_user(**validated_data)


class UpdateUserSerializer(serializers.ModelSerializer):
    password = serializers.CharField(
        min_length=5, max_length=20, write_only=True, required=False
    )
    email = serializers.EmailField(required=False)
    name = serializers.CharField(required=False)
    avatar = serializers.ImageField(required=False)

    class Meta:
        model = get_user_model()
        exclude = [
            "is_active",
            "last_login",
            "is_staff",
            "is_superuser",
            "groups",
            "user_permissions",
            "stripe_customer_id",
            "verified",
            "gender",

        ]

    def update(self, instance, validated_data):

        if "password" in validated_data:
            password = validated_data.pop("password", None)
            instance.password = make_password(password)
        for (key, value) in validated_data.items():
            setattr(instance, key, value)
        instance.save()
        return instance


class UserDeviceID(serializers.Serializer):
    device_id = serializers.CharField()
    registration_token = serializers.CharField()
    device_type = serializers.CharField()


class OTPSendSerializer(serializers.Serializer):
    phone = PhoneNumberField()

    def validate(self, data):
        phone = data.get("phone")
        if not User.objects.filter(phone=phone).exists():
            raise serializers.ValidationError(
                {"phone": "phone number is not registered yet."}
            )
        return data


class OTPVerifySerializer(serializers.Serializer):
    """Data that's needed to verify OTP"""

    # Required
    phone = PhoneNumberField()
    otp = serializers.CharField(max_length=6)
    token = serializers.CharField(read_only=True, max_length=256)
