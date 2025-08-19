from rest_framework import serializers
from rentawi.models.product import Image, Product
from rentawi.models.rate import Rate
from rentawi.models.request import UserRequest
from rentawi.serializers.user import UserSerializer, AddressSerializer
from rentawi.models import Order, OrderItem
from datetime import date


class ImageSerializer(serializers.ModelSerializer):
    class Meta:
        model = Image
        fields = "__all__"


class ProductitemSerializer(serializers.ModelSerializer):
    owner = UserSerializer()
    images = serializers.SerializerMethodField()

    def get_images(self, obj):
        queryset = Image.objects.filter(product=obj).select_related("product")
        return ImageSerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data

    class Meta:
        model = Product
        fields = ["id", "name", "owner", 'images']


class OrderItemSerializer(serializers.ModelSerializer):
    item = ProductitemSerializer()

    class Meta:
        model = OrderItem
        fields = ["item", "quantity"]


class OrderItemSerializerIdsOnly(serializers.ModelSerializer):

    class Meta:
        model = OrderItem
        fields = ['id']


class UserRequestsSerializer(serializers.ModelSerializer):

    class Meta:
        model = UserRequest
        exclude = ["order", 'from_user', 'to_user']


class OrderSerializer(serializers.ModelSerializer):
    user = UserSerializer()
    owner = UserSerializer()
    user_request = UserRequestsSerializer(
        read_only=True, source='userrequest'
    )
    items = serializers.SerializerMethodField()
    address = AddressSerializer()
    counter = serializers.SerializerMethodField()
    has_rated_order = serializers.SerializerMethodField()

    class Meta:
        model = Order
        fields = "__all__"

    def get_items(self, obj):
        queryset = obj.items.all()
        return OrderItemSerializer(
            queryset, many=True, context={"request": self.context["request"]}
        ).data

    def get_counter(self, obj):
        current_date = date.today()
        if obj.date_from <= current_date <= obj.date_to:
            return (obj.date_to - current_date).days
        elif current_date >= obj.date_to:
            return 0

        else:
            return (obj.date_to - obj.date_from).days

    def get_has_rated_order(self, obj):
        user = self.context['request'].user
        return obj.has_user_rated_order(user)


class UpdateOrderStatus(serializers.Serializer):
    status = serializers.CharField()


class UpdateOrderPaymentMethod(serializers.Serializer):
    payment_method = serializers.CharField()
