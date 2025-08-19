import logging
from rest_framework import generics, status
from rest_framework.response import Response
from rentawi.models import Cart, Coupon, Product
from rentawi.serializers.cart import (
    ApplyCouponSerializer,
    CartSerializer,
    CouponListViewSerializer,
    CouponSerializer,
    UpdateCartSerializer,
)
from django.db import transaction

from rentawi.utils.cart_pipeline import CartPipeLine
from rest_framework.views import APIView

from rentawi.utils.custm_pagination import CustomPagination, MyPagination

class CartDetailView(generics.GenericAPIView):
    serializer_class = CartSerializer

    def get(self, request):
        try:
            cart = Cart.objects.get(user=request.user)
        except:
            return Response(
                "no available cart for this user!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = CartSerializer(cart, context={"request": request})
        return Response(serializer.data)


class CartUpdateView(generics.GenericAPIView):
    serializer_class = UpdateCartSerializer

    @transaction.atomic
    def patch(self, request):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        cart_pipeline = CartPipeLine()
        return cart_pipeline.handle_cart(serializer, request)


class ApplyCoupon(generics.GenericAPIView):
    serializer_class = ApplyCouponSerializer

    def post(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        try:
            coupon = Coupon.objects.get(text=serializer.validated_data["coupon_text"])
            product = Product.objects.get(id=serializer.validated_data["product_id"])

            if product.coupon.id == coupon.id and not coupon.expired:
                return Response(
                    CouponSerializer(coupon).data, status=status.HTTP_200_OK
                )
        except:
            return Response(status=status.HTTP_400_BAD_REQUEST)


class CouponProductView(generics.GenericAPIView):
    serializer_class=CouponSerializer
    def post(self, request, format=None):
        serializer = CouponSerializer(data=request.data)
        if serializer.is_valid():
            coupon = Coupon.objects.create(
                user=request.user,
                text=serializer.validated_data['text'],
                amount=serializer.validated_data['amount'],
                percentage=serializer.validated_data[ 'percentage'],
                expire_date=serializer.validated_data['expire_date'],

          
            )
            for product_id in serializer.validated_data['products']:
                print(product_id)

                product = Product.objects.get(id=product_id)
                coupon.products.add(product)
            coupon.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
    
class CouponListView(generics.ListAPIView):
    """
        get all coupons for specific user 
    """
    serializer_class = CouponListViewSerializer
    pagination_class = MyPagination

    def get_queryset(self):
        user = self.request.user
        return Coupon.objects.filter(user=user).order_by("-updated_at")

    def get(self, request, *args, **kwargs):
        queryset = self.get_queryset()
        paginated_queryset = self.paginate_queryset(queryset)
        serializer = self.get_serializer(paginated_queryset, many=True)
        return self.get_paginated_response(serializer.data)


class CouponProductAPIView(APIView):
    def put(self, request, coupon_id, product_id):
        if request.user.is_authenticated:
            try:
                coupon = Coupon.objects.get(pk=coupon_id)
                product = coupon.products.get(pk=product_id)
            except Exception as e:
                logging.error('An error occurred in CouponProductAPIView: %s', e)
                return Response({"detail": "coupon or product does not exist"},status=status.HTTP_404_NOT_FOUND)

            coupon.products.remove(product)

            return Response({"success": True},)
        else:
            return Response({"success": False,"message":"login is required for this request"},status=status.HTTP_403_FORBIDDEN)
