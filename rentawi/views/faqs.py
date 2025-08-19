from rentawi.models.faqs import FAQ
from rentawi.serializers.faqs import FAQSerializer
from rest_framework import generics, permissions


class FAQView(generics.ListAPIView):
    serializer_class = FAQSerializer
    queryset = FAQ.objects.all().order_by("-created_at")
    permission_classes = [
        permissions.AllowAny,
    ]
