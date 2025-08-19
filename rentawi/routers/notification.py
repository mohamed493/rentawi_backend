from django.urls import path, include
from rentawi.views.notification import UserNotification

urlpatterns = [
    path("", UserNotification.as_view(), name="notification"),
]
