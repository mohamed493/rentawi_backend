from django.urls import path, include
from rentawi.views import (
    UserOrdersView,
    OrderDetailView,
    OrderUpdateView,
    UpdateOrderPaymentMethodView,
    CancelOrderView,
    TrackOrderView,
    OrderReceiptView,
    OrderWebHookView
)

urlpatterns = [
    path("my-orders/", UserOrdersView.as_view(), name="my-orders"),
    path("order-details/<int:id>/", OrderDetailView.as_view(), name="order-details"),
    path("update-order/<int:id>/", OrderUpdateView.as_view(), name="update-order"),
    path(
        "update-order-payment/<int:id>/",
        UpdateOrderPaymentMethodView.as_view(),
        name="update-order-payment",
    ),
    path("cancel-order/<int:id>/", CancelOrderView.as_view(), name="cancel-order"),
    path("track-order/<int:id>/", TrackOrderView.as_view(), name="track-order"),
    path("order-receipt/<int:id>/", OrderReceiptView.as_view(), name="order-receipt"),
    path("order-webhook/", OrderWebHookView.as_view(), name="order-webhook"),
]
