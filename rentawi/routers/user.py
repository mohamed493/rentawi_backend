from django.urls import path, include
from rentawi.views import (
    UserCreateView,
    TokenObtainPairView,
    UserUpdateView,
    AddAddressView,
    UserAddress,
    UserUpdateAddressView,
    UserDeleteAddressView,
    UserProfileDataView,
    UserDeviceFCM,
    OTPSend,
    OTPVerify,
    RefreshTokenView,
)

urlpatterns = [
    path("user-create/", UserCreateView.as_view(), name="user-create"),
    path("login/", TokenObtainPairView.as_view(), name="login"),
    path("refresh-token", RefreshTokenView.as_view(), name="refresh-token"),
    path("user-update/", UserUpdateView.as_view(), name="user-update"),
    path("add-address/", AddAddressView.as_view(), name="add-address"),
    path("user-addresses/", UserAddress.as_view(), name="user-addresses"),
    path(
        "update-address/<int:id>/",
        UserUpdateAddressView.as_view(),
        name="update-address",
    ),
    path(
        "delete-address/<int:id>/",
        UserDeleteAddressView.as_view(),
        name="delete-address",
    ),
    path("user-profile-data/", UserProfileDataView.as_view(), name="user-profile-data"),
    path("user-device-id/", UserDeviceFCM.as_view(), name="user-device-id"),
    path("send-otp/", OTPSend.as_view(), name="send-otp"),
    path("verify-otp/", OTPVerify.as_view(), name="verify-otp"),
]
