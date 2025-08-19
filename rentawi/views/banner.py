from rentawi.models.banner import Banner
from rentawi.serializers.banner import BannerSerializer
from rest_framework import generics, permissions


class BannerView(generics.ListAPIView):
    serializer_class = BannerSerializer
    queryset = Banner.objects.all().order_by("-created_at")
    permission_classes = [
        permissions.AllowAny,
    ]
