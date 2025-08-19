# In views.py

from rest_framework import status
from rest_framework.response import Response
from rest_framework.views import APIView
from rentawi.models.transaction import Transaction
from rentawi.models.wallet import Wallet

from rentawi.serializers.referral import ReferralCreateSerializer
from rest_framework import generics, status
from rentawi.serializers.referral import ReferralUpdateSerializer
from rentawi.models import Referral


class ReferralCreateAPIView(generics.GenericAPIView):
    serializer_class = ReferralCreateSerializer

    def post(self, request, *args, **kwargs):
        serializer = ReferralCreateSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save(referrer=request.user)
            # add 10 Riyals to user wallet
            wallet, created = Wallet.objects.get_or_create(
                user=request.user)
            transaction = Transaction.objects.create(
                wallet=wallet,
                transaction_type='credit',
                #   payment_method=card.brand,  # Optional field
                amount=10,
            )
            return Response(serializer.data, status=status.HTTP_201_CREATED)

        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


class ReferralUpdateAPIView(generics.GenericAPIView):
    serializer_class = ReferralUpdateSerializer

    def post(self, request, *args, **kwargs):
        referral_code = self.kwargs.get('referral_code')
        try:
            referral = Referral.objects.get(referral_code=referral_code)
        except Referral.DoesNotExist:
            return Response({"message": "Referral not found"}, status=status.HTTP_404_NOT_FOUND)

        # Check if referral is already expired
        if referral.expired:
            return Response({"message": "Referral is already expired"}, status=status.HTTP_400_BAD_REQUEST)
        # Check if referral recipient is referral referrer
        if referral.referrer == request.user:
            return Response({"message": "You cannot use your own referral code"}, status=status.HTTP_400_BAD_REQUEST)

        # Update the referral with current user as recipient and set expired to True
        wallet, created = Wallet.objects.get_or_create(
            user=request.user)
        transaction = Transaction.objects.create(
            wallet=wallet,
            transaction_type='credit',
            #   payment_method=card.brand,  # Optional field
            amount=10,
        )
        referral.recipient = request.user
        referral.expired = True
        referral.save()

        return Response({"message": "Referral updated successfully"}, status=status.HTTP_200_OK)
