from django.urls import path, include
from rentawi.views import FAQView

urlpatterns = [
    path("", FAQView.as_view(), name="faqs"),
]
