from django.urls import path, include
from rentawi.views import (
    AvailableProductView,
    AddProductImageView,
    AddProductView,
    UserProductsView,
    ProductDetailView,
    BestSellerProductView,
    UserUpdateProductView,
    RelatedProductView,
    AvailableProductViewWithRate,
    UserProductsRevenuView
)
from rentawi.views.product import ProductDeleteAPIView, ProductImageDeleteView


urlpatterns = [
    path(
        "available-products/", AvailableProductView.as_view(), name="available-products"
    ),
    path(
        "available-products-with-rate-filter/", AvailableProductViewWithRate.as_view(), name="available-products-with-rate-filter"
    ),
    path("best-seller/", BestSellerProductView.as_view(), name="best-seller"),
    path("related/<int:product_id>/",
         RelatedProductView.as_view(), name="related"),
    path("add-product-image/", AddProductImageView.as_view(),
         name="add-product-image"),
    path("add-product/", AddProductView.as_view(), name="add-product"),
    path("user-products/<int:id>/",
         UserProductsView.as_view(), name="user-product"),
    path("user-products_revenue/", UserProductsRevenuView.as_view(),
         name="user-products_revenue"),

    path(
        "product-detail/<int:id>/", ProductDetailView.as_view(), name="product-detail"
    ),
    path(
        "update-product/<int:id>/",
        UserUpdateProductView.as_view(),
        name="update-product",
    ),

    path('delete/<int:pk>/',
         ProductDeleteAPIView.as_view(), name='product-delete'),
    path('image/delete/<int:pk>/',
         ProductImageDeleteView.as_view(), name='product-image-delete'),

]
