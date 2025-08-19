from django.urls import path, include
from rentawi.views import (
    SentUserRequestsView,
    ReceivedUserRequestsView,
    UpdateRequestView,
)
from rentawi.views.request import UserOrderCount

urlpatterns = [
    path("my-sent-requests/", SentUserRequestsView.as_view(), name="my-sent-requests"),
    path("user-orders-count/<int:user_id>/", UserOrderCount.as_view(), name="user-orders-count"),

    path(
        "my-received-requests/",
        ReceivedUserRequestsView.as_view(),
        name="my-received-requests",
    ),
    path(
        "update-request/<int:id>/", UpdateRequestView.as_view(), name="update-request"
    ),
]
