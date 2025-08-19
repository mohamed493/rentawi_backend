from django.urls import path, include
from rentawi.views import BannerView

urlpatterns = [
    path("", BannerView.as_view(), name="banner"),
]
