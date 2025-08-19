from django.urls import path, include
from rentawi.views import MoreView

urlpatterns = [
    path("", MoreView.as_view(), name="more"),
]
