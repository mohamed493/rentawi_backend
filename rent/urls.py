from admin_notification.views import check_notification_view
from django import views
from django.contrib import admin
from django.urls import path, re_path
from django.urls.conf import include
from django.conf import settings

from rest_framework import permissions
from django.conf.urls.static import static
from drf_yasg.views import get_schema_view
from drf_yasg import openapi

from django.shortcuts import render
from django.http import HttpResponse

from rent.service_worker import ServiceWorkerView
...

# def my_view(request):
#     context = {'name': 'John'}
#     return render(request, 'index.html', context)
urlpatterns = [
    path('firebase-messaging-sw.js',
         ServiceWorkerView.as_view(), name='service_worker'),
    # django-admin:
    path("admin/", admin.site.urls),
    path('check/notification', check_notification_view,
         name="check_notifications"),

    # path('web/', my_view, name='my_view'),
    path(
        "api/",
        include(
            [
                # user endpoints
                path("user/", include("rentawi.routers.user")),
                # product endpoints
                path("product/", include("rentawi.routers.product")),
                # category endpoints
                path("category/", include("rentawi.routers.category")),
                # chance endpoints
                path("chance/", include("rentawi.routers.chance")),
                # favorite endpoints
                path("favorite/", include("rentawi.routers.favorite")),
                # faqs endpoints
                path("faqs/", include("rentawi.routers.faqs")),
                # more endpoints
                path("more/", include("rentawi.routers.more")),
                # cart endpoints
                path("cart/", include("rentawi.routers.cart")),
                # order endpoints
                path("order/", include("rentawi.routers.order")),
                # request endpoints
                path("request/", include("rentawi.routers.request")),
                # stripe_info endpoints
                path("stripe_info/", include("rentawi.routers.stripe_info")),
                # rate endpoints
                path("notifications/", include("rentawi.routers.notification")),
                # rate endpoints
                path("rate/", include("rentawi.routers.rate")),
                # banner endpoints
                path("banner/", include("rentawi.routers.banner")),
                # contact-us endpoints
                path("contact-us/", include("rentawi.routers.contact")),
                # wallet
                path("wallet/", include("rentawi.routers.wallet")),
                # affiliate
                path("affiliate/", include("rentawi.routers.affiliate")),
                # affiliate
                path("referrals/", include("rentawi.routers.referral")),
                # CollectMoneyRequest
                path("collectMoneyRequest/",
                     include("rentawi.routers.collect_money")),


            ]
        ),
    ),
]

if settings.DEBUG:  # pragma: no cover

    schema_view = get_schema_view(
        openapi.Info(
            title="Rentawi API",
            default_version="1.2",
            description="Rentawi API",
        ),
        public=True,
        permission_classes=[permissions.AllowAny],
    )

    urlpatterns = (
        [
            # Swagger
            path(
                "swagger",
                schema_view.with_ui("swagger", cache_timeout=0),
                name="schema-swagger-ui",
            ),
            path(
                "redoc/",
                schema_view.with_ui("redoc", cache_timeout=0),
                name="schema-redoc",
            ),
        ]
        + urlpatterns
        + static(
            settings.MEDIA_URL,
            document_root=settings.MEDIA_ROOT,
        )
    )
