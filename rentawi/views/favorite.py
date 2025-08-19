from rest_framework import generics, status
from rest_framework.response import Response
from rentawi.models.favorite import Favorite
from rentawi.models.product import Product
from rentawi.serializers.favorite import FavoriteSerializer, UpdateFavoriteSerializer
from rentawi.utils.notification import create_and_send_notification, create_and_send_notification_admin


class FavoriteDetailView(generics.GenericAPIView):
    serializer_class = FavoriteSerializer

    def get(self, request):
        try:
            favorite = Favorite.objects.get(user=request.user)
        except:
            return Response(
                "no available favorite for this user!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = FavoriteSerializer(favorite, context={"request": request})
        return Response(serializer.data)


class FavoriteUpdateView(generics.GenericAPIView):
    serializer_class = UpdateFavoriteSerializer

    def patch(self, request):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        try:
            product = Product.objects.get(
                id=serializer.validated_data["product_id"])
            user_favorite = Favorite.objects.get(user=request.user)
        except:
            return Response(
                "bad product id or user has no favorite yet!",
                status=status.HTTP_400_BAD_REQUEST,
            )
        if user_favorite.product.filter(pk=product.pk).exists():
            user_favorite.product.remove(product)
        else:
            user_favorite.product.add(product)
        # create_and_send_notification_admin(
        #     'user liked', f"{product.name}")
        return Response("successful operation!", status=status.HTTP_200_OK)
