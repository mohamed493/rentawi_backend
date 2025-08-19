from rest_framework import serializers
from rentawi.models.category import Category
from rentawi.models.favorite import Favorite
from rentawi.models.product import PRODUCT_STATUS, Image, Product
from django.db.models import Case, When, BooleanField

from django.utils import timezone


class CategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Category
        fields = "__all__"


class CategoryDetailSerializer(serializers.ModelSerializer):
    products = serializers.SerializerMethodField()

    class Meta:
        model = Category
        fields = "__all__"

    def get_products(self, obj):
        from rentawi.serializers.product import ProductCategorySerializer

        if self.context["request"].user.is_authenticated:
            favorite_products = list(
                Favorite.objects.get(
                    user=self.context["request"].user
                ).product.values_list("id", flat=True)
            )
            queryset = (
                Product.objects.filter(category=obj)
                .order_by("-created_at")
                .filter(available_to__gte=timezone.now())
                # .select_related("owner", "renter", "category")
                .annotate(
                    is_favorite=Case(
                        When(id__in=favorite_products, then=True),
                        default=False,
                        output_field=BooleanField(),
                    )
                )
            )
        else:
            queryset = (
                Product.objects.filter(category=obj)
                .filter(available_to__gte=timezone.now())
                .order_by("-created_at")
                # .select_related("owner", "renter", "category")
            )

        return ProductCategorySerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data
