from rest_framework import serializers
from django.contrib.auth import get_user_model
from rentawi.models import Product, PRODUCT_STATUS, INSURANCE_OPTION, Image
from rentawi.models.order import OrderItem
from rentawi.models.rate import Rate
from rentawi.serializers.order import OrderItemSerializer, OrderItemSerializerIdsOnly
from rentawi.serializers.rate import RateSerializer
from rentawi.serializers.rentPeriods import RentPeriodSerializer
from rentawi.serializers.user import UserSerializer, AddressSerializer
from rentawi.serializers.category import CategorySerializer
from django.db.models import Avg
from datetime import timedelta


class ImageSerializer(serializers.ModelSerializer):
    class Meta:
        model = Image
        fields = "__all__"


class AddProductSerializer(serializers.ModelSerializer):
    class Meta:
        model = Product
        exclude = ["renter", "owner", "id", "product_status"]


class UpdateProductSerializer(serializers.ModelSerializer):
    class Meta:
        model = Product
        exclude = ["renter", "owner", "id", "product_status"]


class ProductSerializer(serializers.ModelSerializer):
    owner = UserSerializer()
    renter = UserSerializer()
    category = CategorySerializer()
    images = serializers.SerializerMethodField()
    address = AddressSerializer()
    product_rates = serializers.SerializerMethodField()
    rates = serializers.SerializerMethodField()
    is_favorite = serializers.BooleanField(default=False)
    item_count = serializers.SerializerMethodField()
    rent_periods = serializers.SerializerMethodField()
    is_rented = serializers.SerializerMethodField()

    class Meta:
        model = Product
        fields = "__all__"

    def get_images(self, obj):
        queryset = Image.objects.filter(product=obj).select_related("product")
        return ImageSerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data

    def get_rates(self, obj):
        return (
            Rate.objects.filter(product=obj)
            .select_related("product")
            .aggregate(rates=Avg("rate"))["rates"]
        )

    def get_item_count(self, obj):
        # Get the count of OrderItem instances associated with the Coupon object passed in the context
        # how many times the coupon is used for which product
        coupon = self.context.get('coupon')
        if coupon:
            return obj.item.filter(coupon=coupon).count()
        else:
            return obj.item.count()

    def get_rent_periods(self, obj):
        rent_periods = obj.rent_periods.all().order_by(
            'start_date')  # Sort by start date
        return RentPeriodSerializer(rent_periods, many=True, context={"request": self.context["request"]}).data

    def get_is_rented(self, obj):
        total_rent_days = sum(
            (period.end_date - period.start_date).days + 1 for period in obj.rent_periods.all())
        available_period_days = (
            obj.available_to - obj.available_from).days + 1

        return total_rent_days > 0 and total_rent_days >= available_period_days

    def get_product_rates(self, obj):
        # Limiting product_rates to three
        queryset = Rate.objects.filter(product=obj).order_by('id')[:3]
        return RateSerializer(queryset,
                              many=True, read_only=True, context={"request": self.context["request"]}).data


class UserProductsRevenueSerializer(serializers.ModelSerializer):
    images = serializers.SerializerMethodField()
    total_revenue = serializers.FloatField()
    avg_rate = serializers.FloatField()
    num_of_rent = serializers.IntegerField()
    num_of_days_rent = serializers.DurationField(default=timedelta(days=1))

    class Meta:
        model = Product
        fields = [
            "name",
            "description",
            "total_revenue",
            "images",
            "avg_rate",
            "num_of_rent",
            "num_of_days_rent"
        ]

    def get_images(self, obj):
        queryset = Image.objects.filter(product=obj).select_related("product")
        return ImageSerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data


class ProductCategorySerializer(serializers.ModelSerializer):

    images = serializers.SerializerMethodField()
    rates = serializers.SerializerMethodField()
    is_favorite = serializers.BooleanField(default=False)
    address = AddressSerializer()

    class Meta:
        model = Product
        exclude = ('created_at', 'updated_at', 'owner', 'renter', 'category')

    def get_images(self, obj):
        queryset = Image.objects.filter(product=obj).select_related("product")
        return ImageSerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data

    def get_rates(self, obj):
        return (
            Rate.objects.filter(product=obj)
            .select_related("product")
            .aggregate(rates=Avg("rate"))["rates"]
        )
