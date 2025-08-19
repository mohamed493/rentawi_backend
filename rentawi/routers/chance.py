from django.urls import path, include
from rentawi.views import (
    ChanceView,
    ChanceDetailView,
    AddChanceView,
    AddChanceImageView,
)

urlpatterns = [
    path("chances/", ChanceView.as_view(), name="chances"),
    path("chance-detail/<int:id>/", ChanceDetailView.as_view(), name="chance-detail"),
    path("add-chance/", AddChanceView.as_view(), name="add-chance"),
    path("add-chance-image/", AddChanceImageView.as_view(), name="add-chance-image"),
]
