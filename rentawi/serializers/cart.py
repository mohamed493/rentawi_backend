from rest_framework import serializers
from rentawi.models.cart import Cart, CartItem, Coupon
from rentawi.models.order import OrderItem
from rentawi.models.product import Product
from rentawi.serializers.product import ProductSerializer

from django.db.models import Count


class CartItemSerializer(serializers.ModelSerializer):
    item = ProductSerializer()

    class Meta:
        model = CartItem
        fields = ["item", "quantity", "get_total_item_price"]


class CartSerializer(serializers.ModelSerializer):
    items = serializers.SerializerMethodField()

    class Meta:
        model = Cart
        fields = ["user", "items", "get_cart_total"]

    def get_items(self, obj):
        queryset = obj.items.all()
        return CartItemSerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data


class UpdateCartSerializer(serializers.Serializer):
    date_from = serializers.DateField()
    date_to = serializers.DateField()
    product_id = serializers.IntegerField()
    quantity = serializers.IntegerField(default=1)
    address = serializers.IntegerField()
    total = serializers.FloatField()
    total_rent_price = serializers.FloatField()

    payment = serializers.IntegerField()
    # 0 is credit card and stripe
    # 1 is cash on delivery
    # 2 is RENTAWI WALLET

# TODO change ApplyCoupon to accept the new model


class ApplyCouponSerializer(serializers.Serializer):
    product_id = serializers.IntegerField()
    coupon_text = serializers.CharField()


class CouponSerializer(serializers.ModelSerializer):
    products = serializers.ListField(child=serializers.IntegerField())

    def validate_products(self, products):
        for product_id in products:
            try:
                product = Product.objects.get(id=product_id)
            except Product.DoesNotExist:
                raise serializers.ValidationError(
                    f"Product with ID {product_id} does not exist.")
        return products

    class Meta:
        model = Coupon
        fields = ['id', 'text', 'amount',
                  'percentage', 'expire_date', 'products']


class CouponListViewSerializer(serializers.ModelSerializer):
    products = serializers.SerializerMethodField()

    class Meta:
        model = Coupon
        fields = ['id', 'text', 'amount', 'percentage',
                  'expire_date', 'products', 'couponOrderItem']

    def get_products(self, obj):

        if self.context["request"].user.is_authenticated:
            queryset = (
                Product.objects.filter(coupons=obj)
                .order_by("-created_at")
                .select_related("owner", "renter", "category")
            )
        return ProductSerializer(
            queryset, many=True, context={"request": self.context["request"], 'coupon': obj}
        ).data

# class CouponListViewSerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Coupon
#         fields = ['id', 'text', 'amount', 'percentage','expire_date','products']
