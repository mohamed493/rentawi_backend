from django.urls import path, include
from rentawi.views import CategoryView, CategoryDetailView

urlpatterns = [
    path("categories/", CategoryView.as_view(), name="categories"),
    path(
        "category-detail/<int:id>/",
        CategoryDetailView.as_view(),
        name="category-detail",
    ),
]
