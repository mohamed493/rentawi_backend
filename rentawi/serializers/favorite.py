from rest_framework import serializers
from rentawi.models.favorite import Favorite
from rentawi.models.product import Product
from rentawi.serializers.product import ProductSerializer
from django.db.models import Case, When, BooleanField

from django.utils import timezone


class FavoriteSerializer(serializers.ModelSerializer):
    product = serializers.SerializerMethodField()

    class Meta:
        model = Favorite
        fields = "__all__"

    def get_product(self, obj):
        favorite_products = list(
            Favorite.objects.get(user=self.context["request"].user).product.values_list(
                "id", flat=True
            )
        )
        # to get only avaliable products
        queryset = obj.product.all().filter(available_to__gte=timezone.now()).annotate(
            is_favorite=Case(
                When(id__in=favorite_products, then=True),
                default=False,
                output_field=BooleanField(),
            )
        )
        return ProductSerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data


class UpdateFavoriteSerializer(serializers.Serializer):
    product_id = serializers.IntegerField()
