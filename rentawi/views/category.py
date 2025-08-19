from rest_framework import generics, status, serializers, permissions
from rest_framework.response import Response
from rentawi.models.category import Category
from rentawi.serializers.category import CategorySerializer, CategoryDetailSerializer
from rentawi.serializers.product import ProductSerializer
from rentawi.models.product import Product, PRODUCT_STATUS


class CategoryView(generics.GenericAPIView):
    serializer_class = CategorySerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    def get(self, request, *args, **kwargs):
        try:
            queryset = Category.objects.all().order_by("-created_at")
        except:
            return Response(
                "no available categories!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = CategorySerializer(queryset, many=True)
        return Response(serializer.data)


class CategoryDetailView(generics.GenericAPIView):
    serializer_class = CategoryDetailSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    def get(self, request, id):
        try:
            category = Category.objects.get(id=id)
        except:
            return Response(
                "no available categories!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = CategoryDetailSerializer(category, context={"request": request})
        return Response(serializer.data)
