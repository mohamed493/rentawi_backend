from django.urls import path, include
from rentawi.views import FavoriteDetailView, FavoriteUpdateView

urlpatterns = [
    path("my-favorite/", FavoriteDetailView.as_view(), name="my-favorite"),
    path("favorite-update/", FavoriteUpdateView.as_view(), name="favorite-update"),
]
