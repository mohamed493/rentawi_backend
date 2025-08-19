# urls.py

from django.urls import path

from rentawi.views.collect_money import CollectMoneyRequestAPIView

urlpatterns = [
    path('create/', CollectMoneyRequestAPIView.as_view(),
         name='collect_money-create'),

]
