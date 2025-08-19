from django.urls import path, include
from rentawi.views import CartDetailView, CartUpdateView, ApplyCoupon ,CouponProductView
from rentawi.views.cart import CouponListView, CouponProductAPIView

urlpatterns = [
    path("my-cart/", CartDetailView.as_view(), name="my-cart"),
    path("update-cart/", CartUpdateView.as_view(), name="update-cart"),
    path("apply-coupon/", ApplyCoupon.as_view(), name="apply-coupon"),
    path('create_coupon/', CouponProductView.as_view(), name='coupon-product'),
    # path('user-coupons/<int:id>/', CouponListViewDetail.as_view(), name='coupon-detail'),
    path('user-coupons/', CouponListView.as_view(), name='coupon-list'),
    path('coupon/product/<int:product_id>/<int:coupon_id>/', CouponProductAPIView.as_view(), name='coupon-product'),

]
