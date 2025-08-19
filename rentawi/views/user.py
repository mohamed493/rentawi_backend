import logging
from rest_framework import generics, status, permissions
from rest_framework.response import Response
from rest_framework_simplejwt.views import TokenObtainPairView, TokenRefreshView
from rest_framework_simplejwt.tokens import RefreshToken
from rentawi.models.wallet import Wallet
from rentawi.serializers.user import (
    OTPSendSerializer,
    OTPVerifySerializer,
    UserSerializer,
    CreateUserSerializer,
    UpdateUserSerializer,
    AddressSerializer,
    AddAddressSerializer,
    UserDeviceID,
)
from django.contrib.auth import get_user_model
from rest_framework.parsers import MultiPartParser
from django.db import transaction
from rest_framework_simplejwt.serializers import (
    TokenObtainPairSerializer,
    TokenRefreshSerializer,
)
from rest_framework.parsers import MultiPartParser, FormParser
from rentawi.models import Address
from typing import cast
from rentawi.utils.notification import *
from rentawi.utils.oto_pipeline import call_otto_delivery_api
from rentawi.utils.sms import SmsProvider


class UserCreateView(generics.GenericAPIView):
    serializer_class = CreateUserSerializer
    parser_classes = [MultiPartParser]

    @transaction.atomic
    def post(self, request):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        user = serializer.save()
        wallet = Wallet.objects.create(user=user)
        token = RefreshToken.for_user(serializer.instance)

        return Response(
            {
                "token": str(token.access_token),
                "refresh_token": str(token),
                "user": UserSerializer(
                    instance=user, context={"request": request}
                ).data,
            },
            status=status.HTTP_201_CREATED,
        )


class UserLogin(TokenObtainPairView):
    """
    An end point for the user token
    """

    serializer_class = TokenObtainPairSerializer


class RefreshTokenView(TokenRefreshView):
    """
    An end point for the user token refresh
    """

    serializer_class = TokenRefreshSerializer


class UserUpdateView(generics.GenericAPIView):
    parser_classes = (MultiPartParser, FormParser)
    serializer_class = UpdateUserSerializer

    def patch(self, request):
        try:
            user = cast(get_user_model(), request.user)
        except:
            return Response("User not found", status=status.HTTP_401_UNAUTHORIZED)

        serializer = self.get_serializer(user, data=request.data, partial=True)
        if not serializer.is_valid():
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        serializer.save()
        token = RefreshToken.for_user(user)

        return Response(
            {
                "token": str(token.access_token),
                "refresh": str(token),
                "user": UserSerializer(
                    instance=user, context={"request": request}
                ).data,
            },
            status=status.HTTP_200_OK,
        )


class AddAddressView(generics.GenericAPIView):
    serializer_class = AddAddressSerializer

    def post(self, request):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        new_address = serializer.save(user=request.user)
        if new_address.is_default:
            # Update the default field for all other addresses to False
            request.user.addresses.exclude(
                id=new_address.id).update(is_default=False)

        return Response(AddressSerializer(new_address).data, status=status.HTTP_201_CREATED)


class UserAddress(generics.GenericAPIView):
    serializer_class = AddressSerializer

    def get(self, request, *args, **kwargs):
        try:
            queryset = Address.objects.filter(
                user=request.user).select_related("user")
        except:
            return Response("no available addresses!", status=status.HTTP_404_NOT_FOUND)
        serializer = AddressSerializer(queryset, many=True)

        return Response(serializer.data)


class UserUpdateAddressView(generics.GenericAPIView):
    serializer_class = AddAddressSerializer

    def patch(self, request, id):
        try:
            address = Address.objects.get(user=request.user, id=id)
        except:
            return Response("Address not found", status=status.HTTP_400_BAD_REQUEST)

        serializer = self.get_serializer(
            address, data=request.data, partial=True)
        if not serializer.is_valid():
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        serializer.save()
        if serializer.is_default:
            # Update the default field for all other addresses to False
            request.user.addresses.exclude(
                id=address.id).update(is_default=False)
        return Response("address updated successfully", status=status.HTTP_200_OK)


class UserDeleteAddressView(generics.GenericAPIView):
    def delete(self, request, id, format=None):
        try:
            address = Address.objects.get(id=id, user=request.user)
            address.delete()
            return Response(
                "address deleted successfully!", status=status.HTTP_204_NO_CONTENT
            )
        except:
            return Response("can not delete address associated with order", status=status.HTTP_404_NOT_FOUND)


class UserProfileDataView(generics.GenericAPIView):
    serializer_class = UserSerializer

    def get(self, request, *args, **kwargs):
        try:
            user = cast(get_user_model(), request.user)
        except:
            return Response("user not authorized!", status=status.HTTP_401_UNAUTHORIZED)
        serializer = UserSerializer(user, context={"request": request})
        return Response(serializer.data)


class UserDeviceFCM(generics.GenericAPIView):
    serializer_class = UserDeviceID

    def post(self, request):
        serializer = self.get_serializer(data=request.data)

        if serializer.is_valid():
            device = get_or_create_user_device(
                request.user,
                serializer.validated_data.get("device_id"),
                serializer.validated_data.get("registration_token"),
            )
            device.type = serializer.validated_data.get("device_type").lower()
            device.active = True
            device.save()
           # send_push_notification(request.user,"django","Django on fire")
            return Response(
                "user device info updated successfully", status=status.HTTP_200_OK
            )
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


class OTPSend(generics.GenericAPIView):
    serializer_class = OTPSendSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    def post(self, request):
        serializer = OTPSendSerializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        phone = serializer.data.get("phone")
        user = User.objects.get(phone=phone)
        logging.warning(f"======================>{user}")
        try:
            user = User.objects.get(phone=phone)
        except User.DoesNotExist:
            return Response(
                "Invalid phone number", status=status.HTTP_422_UNPROCESSABLE_ENTITY
            )
        provider = SmsProvider()
        provider.send_otp(user)
        return Response(status=status.HTTP_200_OK)


class OTPVerify(generics.GenericAPIView):
    serializer_class = OTPVerifySerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    def post(self, request):
        serializer = OTPVerifySerializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        phone = serializer.data.get("phone")
        otp = serializer.data.get("otp")
        provider = SmsProvider()
        try:
            user = User.objects.get(phone=phone)
        except User.DoesNotExist:
            return Response("user not found!", status=status.HTTP_404_NOT_FOUND)
        if not provider.verify_otp(user) or str(otp) != str(
            user.otp_object(
                user.one_time_passwords.latest("created").key.encode()
            ).token()
        ):
            return Response(
                "Invalid or expired otp!", status=status.HTTP_400_BAD_REQUEST
            )
        user.verified = True
        user.save(update_fields=["verified"])
        return Response()
