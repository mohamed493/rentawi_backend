from django.conf import settings
from rest_framework import generics
from collections import OrderedDict
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status
import stripe
from rentawi.models.stripe_info import StripeCardInfo
from rentawi.models.transaction import Transaction
from rentawi.models.wallet import Wallet
from rentawi.serializers.transacation import TransactionDetailsSerializer, TransactionSerializer

from rentawi.serializers.wallet import WalletChargeSerializer
from django.db import transaction
from drf_yasg.utils import swagger_auto_schema
from drf_yasg import openapi
from rest_framework import generics, permissions
from rest_framework.response import Response


class WalletChargeView(generics.GenericAPIView):
    serializer_class = WalletChargeSerializer

    def post(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        wallet, created = Wallet.objects.get_or_create(
            user=request.user)
        transaction = Transaction.objects.create(
            wallet=wallet,
            transaction_type='credit',
            #   payment_method=card.brand,  # Optional field
            amount=serializer.validated_data["amount"],
        )
        return Response({'success': True}, status=status.HTTP_200_OK)


# class WalletCharge(APIView):

#     @swagger_auto_schema(
#         request_body=WalletChargeSerializer,
#         operation_description="Charge the user's wallet with the specified amount.",
#         responses={
#             status.HTTP_200_OK: openapi.Response(
#                 description='Success',
#                 schema=openapi.Schema(
#                     type='object',
#                     properties={
#                         'success': openapi.Schema(type='boolean')
#                     }
#                 )
#             ),
#             status.HTTP_400_BAD_REQUEST: openapi.Response(
#                 description='Bad Request',
#                 schema=openapi.Schema(
#                     type='object',
#                     properties={
#                         'error': openapi.Schema(type='string')
#                     }
#                 )
#             )
#         }
#     )
#     @transaction.atomic
#     def post(self, request, format=None):
#         try:
#             serializer = WalletChargeSerializer(data=request.data)
#             if serializer.is_valid():
#                 amount = serializer.validated_data['amount']
#               #  payment_method = serializer.validated_data.get('transactions', [OrderedDict([('transaction_type', 'credit'), ('payment_method', 'visa')])])[0]['payment_method']
#               #  transaction_type = serializer.validated_data.get('transactions', [OrderedDict([('transaction_type', 'credit'), ('payment_method', 'visa')])])[0]['transaction_type']
#                 card = StripeCardInfo.objects.get(
#                     id=int(serializer.validated_data["card_id"]), user=request.user)
#                # if  transaction_type=='credit':
#                 created_intent = stripe.PaymentIntent.create(
#                     amount=int(amount * 100),
#                     currency="usd",
#                     customer=request.user.stripe_customer_id,
#                     payment_method=card.payment_method_id,
#                     off_session=True,
#                     confirm=True,
#                 )
#                 wallet, created = Wallet.objects.get_or_create(
#                     user=request.user)
#                 # if transaction_type=='debit' and wallet.available_balance < amount:
#                 #     return Response({'message': 'payment required'}, status=status.HTTP_402_PAYMENT_REQUIRED)

#                 transaction = Transaction.objects.create(
#                     wallet=wallet,
#                     transaction_type='credit',
#                     payment_method=card.brand,  # Optional field
#                     amount=amount
#                 )
#                 return Response({'success': True}, status=status.HTTP_200_OK)
#             else:
#                 return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
#         except Exception as e:
#             return Response({'error': str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


class WalletBalanceView(generics.RetrieveAPIView):
    queryset = Wallet.objects.all()
    permission_classes = [permissions.IsAuthenticated]

    def get(self, request, *args, **kwargs):
        wallet = self.request.user.wallet
        available_balance = wallet.available_balance
        total_balance = wallet.total_balance
        suspended_balance = wallet.suspended_balance

        return Response({
            'available_balance': available_balance,
            'total_balance': total_balance,
            'suspended_balance': suspended_balance

        })


class TransactionList(generics.ListAPIView):
    serializer_class = TransactionDetailsSerializer

    def get_queryset(self):
        # Filter transactions for the authenticated user
        return Transaction.objects.filter(wallet__user=self.request.user).order_by('-created_at')
