from django.urls import path, include
from rentawi.views import AddContactView

urlpatterns = [
    path("", AddContactView.as_view(), name="contact-us"),
]
