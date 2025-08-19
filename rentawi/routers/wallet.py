from django.urls import path

from rentawi.views.wallet import TransactionList, WalletBalanceView, WalletChargeView


urlpatterns = [
    path('charge-wallet/', WalletChargeView.as_view()),
    path('wallet/balances/', WalletBalanceView.as_view(), name='wallet_balance'),
    path('wallet/transactions/', TransactionList.as_view(), name='transactions'),

]
