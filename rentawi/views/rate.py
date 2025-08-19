from rest_framework import generics, status
from rest_framework.response import Response
from rentawi.models.product import Product
from rentawi.models.rate import Rate
from rentawi.serializers.rate import AddRateSerializer, RateSerializer, AddUserRateSerializer
from django.db.models import Avg
from rest_framework.parsers import MultiPartParser, FormParser


class AddRateView(generics.GenericAPIView):
    serializer_class = AddRateSerializer
    parser_classes = (MultiPartParser, FormParser)

    def post(self, request, *args, **kwargs):
        serializer = AddRateSerializer(data=request.data)

        if serializer.is_valid():
            serializer.save(creator=request.user)
            return Response(serializer.data, status=status.HTTP_201_CREATED)

        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


class RateUserView(generics.GenericAPIView):
    serializer_class = AddUserRateSerializer

    def post(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        rate = serializer.save(creator=request.user)
        return Response(
            RateSerializer(rate, context={"request": request}).data,
            status=status.HTTP_201_CREATED,
        )


class AllRateUserView(generics.GenericAPIView):
    serializer_class = RateSerializer

    def get(self, request, *args, **kwargs):
        product_id = self.kwargs.get('product_id')
        rates = Rate.objects.filter(product_id=product_id)
        serializer = self.get_serializer(rates, many=True)
        return Response(serializer.data)


class UserRatesView(generics.GenericAPIView):
    serializer_class = None

    def get(self, request, user_id):
        response = Response(
            Rate.objects.filter(user__id=user_id)
            .aggregate(rates=Avg("rate"))
        )
        return response
