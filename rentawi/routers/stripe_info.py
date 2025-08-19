from django.urls import path, include
from rentawi.views import AddUserCardView, PayOrderView, UserCardList,CreatePaymentView

urlpatterns = [
    path("add-card/", AddUserCardView.as_view(), name="add-card"),
    path("pay-order/", PayOrderView.as_view(), name="pay-order"),
    path("user-cards/", UserCardList.as_view(), name="user-cards"),
    path("create-payment/", CreatePaymentView.as_view(), name="create-payment"),

]
