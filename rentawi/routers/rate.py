from django.http import HttpResponse
from django.urls import path, include
from rentawi.views.rate import *


import sentry_sdk


def trigger_error(request):
    try:
        # Some code that may raise an exception
        raise ValueError("This is an example exception")
    except Exception as e:
        # Manually capture the exception
        sentry_sdk.capture_exception(e)

    return HttpResponse("Hello, World!")


urlpatterns = [
    path("add/", AddRateView.as_view(), name="add-rate"),
    path("rate-user/", RateUserView.as_view(), name="rate-user"),
    path("user-rates/<int:user_id>/", UserRatesView.as_view(), name="user-rates"),

    path('all/<int:product_id>/',
         AllRateUserView.as_view(), name='all-product-rates'),
    # path('sentry-debug/', trigger_error),


]
