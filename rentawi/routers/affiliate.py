from django.urls import path

from rentawi.views.affiliate import AffiliateCreateView

urlpatterns = [
    path('affiliates-create/', AffiliateCreateView.as_view(), name='affiliate-create'),
    # Add other URLs if needed
]
