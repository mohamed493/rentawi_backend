from rentawi.models.more import More
from rentawi.serializers.more import MoreSerializer
from rest_framework import generics, permissions


class MoreView(generics.ListAPIView):
    serializer_class = MoreSerializer
    queryset = More.objects.all().order_by("-created_at")
    permission_classes = [
        permissions.AllowAny,
    ]
