from rest_framework import generics
from rest_framework.permissions import IsAuthenticated

from rentawi.models.affiliate import Affiliate
from rentawi.serializers.affiliate import AffiliateSerializer


class AffiliateCreateView(generics.CreateAPIView):
    queryset = Affiliate.objects.all()
    serializer_class = AffiliateSerializer
    permission_classes = (IsAuthenticated,)  # Require authentication for this view

    def perform_create(self, serializer):
        serializer.save(affiliater=self.request.user)  # Associate the authenticated user as the affiliate
