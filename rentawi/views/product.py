from typing import cast
from rest_framework import generics, status, serializers, permissions
from rest_framework.response import Response
from rentawi import models
from rentawi.models.order import Order, OrderItem
from rentawi.models.user import User
from rentawi.serializers.product import (
    ProductSerializer,
    ImageSerializer,
    AddProductSerializer,
    UpdateProductSerializer,
    UserProductsRevenueSerializer,
)
from rentawi.serializers.category import CategorySerializer
from rentawi.models import Product, Category, PRODUCT_STATUS, Image, Address
from rest_framework.parsers import MultiPartParser, FormParser
from rentawi.utils.helpers import modify_input_for_multiple_files_product
import logging
from django.db import transaction
from django_filters.rest_framework import DjangoFilterBackend
from rest_framework import filters
from django_filters import rest_framework as dj_filters
from django.db.models import Case, When, BooleanField
from rentawi.models.favorite import Favorite
from django.db.models import Avg, Count, Q, Sum
from django.db.models.functions import Coalesce
# from django.contrib.gis.db.models.functions import Distance
# from django.contrib.gis.geos import Point
from django.db.models import FloatField, F, ExpressionWrapper, DurationField, Value
from django.db.models.functions import Cos, Power, Radians, Sin, Sqrt, ASin
from datetime import timedelta
from django.shortcuts import get_object_or_404
from rentawi.utils.notification import create_and_send_notification_admin

from rentawi.utils.permissions.delet_permission import IsOwnerOrReadOnly
from rest_framework import generics, permissions
from django.utils import timezone


class ProductFilter(dj_filters.FilterSet):
    min_price = dj_filters.NumberFilter(
        field_name="rent_price", lookup_expr="gte")
    max_price = dj_filters.NumberFilter(
        field_name="rent_price", lookup_expr="lte")


class AvailableProductView(generics.ListAPIView):
    serializer_class = ProductSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    filter_backends = [
        filters.SearchFilter,
        DjangoFilterBackend,
        filters.OrderingFilter,
    ]
    search_fields = ["name", "=ref_number", "=owner__name"]
    filterset_class = ProductFilter
    ordering_fields = ["rent_price"]

    def get_queryset(self):
        if self.request.user.is_authenticated:
            favorite_products = list(
                Favorite.objects.get(user=self.request.user).product.values_list(
                    "id", flat=True
                )
            )
            queryset = Product.objects.exclude(
                product_status=PRODUCT_STATUS.INREVIEW).order_by("-created_at").filter(available_to__gte=timezone.now()).select_related("owner", "renter", "category").annotate(
                is_favorite=Case(
                    When(id__in=favorite_products, then=True),
                    default=False,
                    output_field=BooleanField(),
                )
            )
        else:
            queryset = Product.objects.exclude(Q(product_status=PRODUCT_STATUS.INREVIEW)).filter(available_to__gte=timezone.now()).order_by(
                "-created_at").select_related("owner", "renter", "category")

        lat = self.request.query_params.get('lat', None)
        long = self.request.query_params.get('long', None)
        if lat and long:
            from django.db.models import F
            # useing Haversine formula  to get products near by user
            queryset = queryset.annotate(
                dlat=Radians(F('address__latitude') - float(lat)),
                dlon=Radians(F('address__longitude') - float(long)),
                a=Power(Sin(F('dlat') / 2), 2) + Cos(Radians(float(lat))) *
                Cos(Radians(F('address__longitude'))) *
                Power(Sin(F('dlon') / 2), 2),
                c=2 * ASin(Sqrt(F('a'))),
                distance_km=6371 * F('c')
            ).filter(distance_km__lte=1000).order_by('distance_km')

        rate_filter = self.request.query_params.get('rate', None)
        if rate_filter == '1':
            queryset = queryset.annotate(avg_rate=Coalesce(
                Avg('product_rates__rate'), 0.0, output_field=FloatField())).order_by('-avg_rate')
        elif rate_filter == '0':
            queryset = queryset.annotate(avg_rate=Coalesce(
                Avg('product_rates__rate'), 0.0, output_field=FloatField())).order_by('avg_rate')
        return queryset


class AvailableProductViewWithRate(generics.ListAPIView):
    serializer_class = ProductSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    search_fields = ["name", "=ref_number", "=owner__name"]

    def get_queryset(self):
        if self.request.user.is_authenticated:
            if self.request.data.pop('rate') == 0:
                favorite_products = list(
                    Favorite.objects.get(user=self.request.user).product.values_list(
                        "id", flat=True
                    )
                )
                return (
                    Product.objects.exclude(
                        product_status=PRODUCT_STATUS.INREVIEW)
                    .order_by("-created_at")
                    .filter(available_to__gte=timezone.now())
                    .select_related("owner", "renter", "category")
                    .annotate(
                        is_favorite=Case(
                            When(id__in=favorite_products, then=True),
                            default=False,
                            output_field=BooleanField(),
                        ),
                        rate_average=Avg("product_rates__rate")
                    )
                ).order_by("-rate_average")
            else:
                return (
                    Product.objects.exclude(
                        product_status=PRODUCT_STATUS.INREVIEW)
                    .order_by("-created_at")
                    .filter(available_to__gte=timezone.now())
                    .select_related("owner", "renter", "category")
                    .annotate(
                        is_favorite=Case(
                            When(id__in=favorite_products, then=True),
                            default=False,
                            output_field=BooleanField(),
                        ),
                        rate_average=Avg("product_rates__rate")
                    )
                ).order_by("rate_average")
        else:
            if self.request.data.pop('rate') == 0:
                return (
                    Product.objects.exclude(
                        product_status=PRODUCT_STATUS.INREVIEW)
                    .order_by("-created_at")
                    .filter(available_to__gte=timezone.now())
                    .select_related("owner", "renter", "category")
                ).annotate(
                    rate_average=Avg("product_rates__rate")
                ).order_by("-rate_average")
            else:
                return (
                    Product.objects.exclude(
                        product_status=PRODUCT_STATUS.INREVIEW)
                    .order_by("-created_at")
                    .filter(available_to__gte=timezone.now())
                    .select_related("owner", "renter", "category")
                ).annotate(
                    rate_average=Avg("product_rates__rate")
                ).order_by("rate_average")


class RelatedProductView(generics.ListAPIView):
    serializer_class = ProductSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    filter_backends = [
        filters.SearchFilter,
        DjangoFilterBackend,
        filters.OrderingFilter,
    ]
    search_fields = ["name", "ref_number", "owner__name"]
    filterset_class = ProductFilter
    ordering_fields = ["rent_price"]

    def get_queryset(self):
        product = Product.objects.get(id=self.kwargs["product_id"])
        if self.request.user.is_authenticated:
            favorite_products = list(
                Favorite.objects.get(user=self.request.user).product.values_list(
                    "id", flat=True
                )
            )
            return (
                Product.objects.exclude(
                    category=product.category, product_status=PRODUCT_STATUS.INREVIEW
                )
                .order_by("-created_at")
                .select_related("owner", "renter", "category")
                .filter(available_to__gte=timezone.now())
                .annotate(
                    is_favorite=Case(
                        When(id__in=favorite_products, then=True),
                        default=False,
                        output_field=BooleanField(),
                    )
                )
                .exclude(id=product.id)
            )
        else:
            return (
                Product.objects.exclude(
                    product_status=PRODUCT_STATUS.INREVIEW, category=product.category
                )
                .order_by("-created_at")
                .select_related("owner", "renter", "category")
                .filter(available_to__gte=timezone.now())
                .exclude(id=product.id)
            )


class BestSellerProductView(generics.ListAPIView):
    serializer_class = ProductSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    filter_backends = [
        filters.SearchFilter,
        DjangoFilterBackend,
        filters.OrderingFilter,
    ]
    search_fields = ["name", "ref_number", "owner__name"]
    filterset_class = ProductFilter
    ordering_fields = ["rent_price"]

    def get_queryset(self):
        # TODO, return best seller products
        products = (
            Product.objects.exclude(product_status=PRODUCT_STATUS.INREVIEW)
            .order_by("-created_at")
            .filter(available_to__gte=timezone.now())
            .select_related("owner", "renter", "category")[:10]
        )
        if self.request.user.is_authenticated:
            favorite_products = list(
                Favorite.objects.get(user=self.request.user).product.values_list(
                    "id", flat=True
                )
            )
            return products.annotate(
                is_favorite=Case(
                    When(id__in=favorite_products, then=True),
                    default=False,
                    output_field=BooleanField(),
                )
            )
        return products


class UserUpdateProductView(generics.GenericAPIView):
    parser_classes = (MultiPartParser, FormParser)
    serializer_class = UpdateProductSerializer
# TODO add the product to review again after updating

    def patch(self, request, id):
        try:
            product = Product.objects.get(
                owner=request.user, id=id,

                # product_status=PRODUCT_STATUS.INREVIEW
            )
        except:
            return Response(
                "product not found or request by someone",
                status=status.HTTP_404_NOT_FOUND,
            )

        serializer = self.get_serializer(
            product, data=request.data, partial=True)
        if not serializer.is_valid():
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        serializer.save()
        return Response(
            ProductSerializer(product, context={"request": request}).data,
            status=status.HTTP_201_CREATED,
        )


class AddProductView(generics.GenericAPIView):
    parser_classes = (MultiPartParser, FormParser)
    serializer_class = AddProductSerializer

    @transaction.atomic
    def post(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        product = serializer.save(owner=request.user)
        create_and_send_notification_admin(
            'product created', "f{product.name}")

        return Response(
            ProductSerializer(product, context={"request": request}).data,
            status=status.HTTP_201_CREATED,
        )


class AddProductImageView(generics.GenericAPIView):
    parser_classes = (MultiPartParser, FormParser)
    serializer_class = ImageSerializer

    @transaction.atomic
    def post(self, request, *args, **kwargs):
        product = request.data["product"]

        # converts querydict to original dict
        images = dict((request.data).lists())["image"]
        flag = 1
        arr = []
        for img_name in images:
            modified_data = modify_input_for_multiple_files_product(
                product, img_name)
            file_serializer = ImageSerializer(data=modified_data)

            if file_serializer.is_valid():
                file_serializer.save()
                arr.append(file_serializer.data)
            else:
                flag = 0

        if flag == 1:
            return Response(arr, status=status.HTTP_201_CREATED)
        else:
            return Response(arr, status=status.HTTP_400_BAD_REQUEST)


class UserProductsView(generics.GenericAPIView):
    serializer_class = ProductSerializer

    def get(self, request, id, *args, **kwargs):
        try:
            owner = get_object_or_404(User, id=id)
            queryset = Product.objects.filter(
                owner=owner).order_by("-created_at")
            serializer = ProductSerializer(
                queryset, many=True, context={"request": request}
            )
            return Response(serializer.data)
        except User.DoesNotExist:
            return Response("No available products for the given user!", status=status.HTTP_404_NOT_FOUND)


class UserProductsRevenuView(generics.GenericAPIView):
    serializer_class = UserProductsRevenueSerializer

    def get(self, request, *args, **kwargs):
        try:
            queryset = Product.objects.filter(owner=request.user).annotate(
                # total_revenue only valid if every order conatains one order item as it should be
                total_revenue=Coalesce(
                    Sum('item__orderItem__total_rent_price'), 0, output_field=FloatField()),
                avg_rate=Coalesce(Avg("product_rates__rate"),
                                  0, output_field=FloatField()),
                num_of_rent=Coalesce(Count('item__orderItem'), 0),
                num_of_days_rent=Coalesce(Sum(ExpressionWrapper((F('item__orderItem__date_to') - F('item__orderItem__date_from')), output_field=DurationField())), timedelta(days=0), output_field=DurationField())).order_by(
                "-created_at"
            )
            total_revenue_sum = queryset.aggregate(Sum('total_revenue'))[
                'total_revenue__sum'] or 0
        except:
            return Response("no available products!", status=status.HTTP_404_NOT_FOUND)
        serializer = UserProductsRevenueSerializer(
            queryset, many=True, context={"request": request}
        )
        return Response({'userProducts': serializer.data, 'total_revenue_sum': total_revenue_sum}, status=status.HTTP_200_OK)


class ProductDetailView(generics.GenericAPIView):
    serializer_class = ProductSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    def get(self, request, id):
        try:
            product = Product.objects.get(id=id)
            if self.request.user.is_authenticated:
                favorite_products = list(
                    Favorite.objects.get(user=self.request.user).product.values_list(
                        "id", flat=True
                    )
                )
                product = Product.objects.annotate(
                    is_favorite=Case(
                        When(id__in=favorite_products, then=True),
                        default=False,
                        output_field=BooleanField(),
                    ),

                ).get(id=id)
        except:
            return Response(
                "no available product with this id!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = ProductSerializer(product, context={"request": request})
        return Response(serializer.data)


class ProductDeleteAPIView(generics.DestroyAPIView):
    queryset = Product.objects.all()
    serializer_class = ProductSerializer
    permission_classes = [IsOwnerOrReadOnly]

    def has_related_order_items(self, product):
        return product.item.exists()

    def destroy(self, request, *args, **kwargs):
        instance = self.get_object()
        # Check if the product is part of any order item
        if self.has_related_order_items(instance):
            return Response({"detail": "Cannot delete the product because it is included in order ."},
                            status=status.HTTP_400_BAD_REQUEST)
        self.perform_destroy(instance)

        return Response(status=status.HTTP_204_NO_CONTENT)


class ProductImageDeleteView(generics.DestroyAPIView):
    queryset = Image.objects.all()
    serializer_class = ImageSerializer
    permission_classes = [permissions.IsAuthenticated]
# the modification required to make product periods

# from datetime import datetime, timedelta
# from django.utils import timezone
# from rest_framework import generics, serializers, status
# from rest_framework.response import Response


# class Rental(models.Model):
#     product = models.ForeignKey(Product, on_delete=models.CASCADE, related_name='rentals')
#     renter = models.ForeignKey(get_user_model(), on_delete=models.CASCADE, related_name='rentals')
#     start_date = models.DateTimeField()
#     end_date = models.DateTimeField()
#     insurance_option = models.CharField(
#         max_length=256,
#         choices=INSURANCE_OPTION.choices,
#         default=INSURANCE_OPTION.INSURANCE_DEPOSIT,
#     )
#     delivery_method = models.CharField(
#         max_length=256,
#         choices=DELIVERY_METHOD.choices,
#         default=DELIVERY_METHOD.USE_RENTAWI,
#     )

#     class Meta:
#         constraints = [
#             models.UniqueConstraint(fields=['product', 'start_date'], name='unique_rental'),
#             models.CheckConstraint(
#                 name='%(app_label)s_%(class)s_valid_times',
#                 check=models.Q(start_date__lt=end_date),
#             )
#         ]

#     def __str__(self) -> str:
#         return f'{self.product} rental by {self.renter} from {self.start_date} to {self.end_date}'


# class Availability(models.Model):
#     product = models.OneToOneField(Product, on_delete=models.CASCADE, related_name='availability')
#     available_from = models.DateTimeField()
#     available_to = models.DateTimeField()

#     class Meta:
#         constraints = [
#             models.CheckConstraint(
#                 name='%(app_label)s_%(class)s_valid_times',
#                 check=models.Q(available_from__lt=available_to),
#             )
#         ]

# class AvailableProductSerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Product
#         fields = '__all__'

# class AvailableProductAPIView(generics.ListAPIView):
#     serializer_class = AvailableProductSerializer

#     def get_queryset(self):
#         # Get the current date and time in UTC timezone
#         now = timezone.now()

#         # Set the start and end dates for checking availability
#         start_date = datetime(now.year, now.month, now.day)
#         end_date = start_date + timedelta(days=1)

#         # Get the rentals that overlap with the current date range
#         rentals = Rental.objects.filter(start_date__lte=end_date, end_date__gte=start_date)

#         # Get the products that have at least one rental
#         rented_products = rentals.values_list('product_id', flat=True)

#         # Get the available products that do not have rentals for the current date range
#         available_products = Product.objects.exclude(id__in=rented_products).filter(availability__available_from__lte=end_date, availability__available_to__gte=start_date)

#         return available_products


# from datetime import datetime, timedelta
# from django.utils import timezone
# from rest_framework import generics, serializers, status
# from rest_framework.response import Response
# from myapp.models import Product, Rental, Availability

# class AvailableProductSerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Product
#         fields = '__all__'

# class AvailableProductAPIView(generics.ListAPIView):
#     serializer_class = AvailableProductSerializer

#     def get_queryset(self):
#         # Get the current date and time in UTC timezone
#         now = timezone.now()

#         # Set the start and end dates for checking availability
#         start_date = datetime(now.year, now.month, now.day)
#         end_date = start_date + timedelta(days=1)

#         # Get the rented product IDs for the requested time period
#         rented_product_ids = Rental.objects.filter(start_date__lte=end_date, end_date__gte=start_date).values_list('product_id', flat=True)

#         # Get the available products that have an availability object for the requested time period and do not have rentals
#         available_products = Product.objects.filter(availability__available_from__lte=end_date, availability__available_to__gte=start_date).exclude(id__in=rented_product_ids)

#         return available_products
