# urls.py

from django.urls import path

from rentawi.views.referral import ReferralCreateAPIView, ReferralUpdateAPIView

urlpatterns = [
    path('create/', ReferralCreateAPIView.as_view(), name='referral-create'),
    path('update/<str:referral_code>/',
         ReferralUpdateAPIView.as_view(), name='referral-update'),
]
