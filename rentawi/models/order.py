from django.db import models

from rentawi.models.abstracts import TimeStampedModel
from rentawi.models.cart import Coupon
from rentawi.models.user import User, Address
from rentawi.models.product import Product
from django.db.models.signals import m2m_changed
from django.dispatch import receiver
import random


class ORDER_STATUS(models.TextChoices):
    pending = "pending", "pending"
    accepted = "accepted", "accepted",
    outForDelivery = 'outForDelivery', 'outForDelivery',
    deliveredToRenter = 'deliveredToRenter', 'deliveredToRenter',
    returnProduct = 'returnProduct', 'returnProduct'
    placed = "placed", "placed"
    shipmentProcessing = "shipmentProcessing", "shipmentProcessing"
    returnProcessing = "returnProcessing", "returnProcessing"
    delivered = "delivered", "delivered"
    returned = "returned", "returned"
    canceled = "canceled", "canceled"
    assignedToWarehouse = "assignedToWarehouse", "assignedToWarehouse"
    branchAssigned = "branchAssigned", "branchAssigned"
    pickupFromStore = "pickupFromStore", "pickupFromStore"
    confirmed = "confirmed", "confirmed"
    Expired = "expired", "expired"


class PAYMENT_METHOD(models.TextChoices):
    STRIPE = "STRIPE", "STRIPE"
    CASH_ON_DELIVERY = "CASH_ON_DELIVERY", "CASH_ON_DELIVERY"
    RENTAWI_WALLET = "RENTAWI_WALLET", "RENTAWI_WALLET"


class Order(TimeStampedModel):
    """database table for orders"""

    user = models.ForeignKey(User, on_delete=models.CASCADE)
    owner = models.ForeignKey(
        User, on_delete=models.CASCADE, related_name='productOwner', null=True)

    items = models.ManyToManyField("OrderItem", related_name='orderItem')
    paied = models.BooleanField(default=False)
    total = models.DecimalField(max_digits=10, decimal_places=2, default=0)
    order_status = models.CharField(
        max_length=20, choices=ORDER_STATUS.choices, default=ORDER_STATUS.pending
    )
    payment_method = models.CharField(
        max_length=20,
        choices=PAYMENT_METHOD.choices,
        default=PAYMENT_METHOD.CASH_ON_DELIVERY,
    )
    address = models.ForeignKey(Address, on_delete=models.DO_NOTHING)
    is_confirmed = models.BooleanField(default=False)
    date_from = models.DateField()
    date_to = models.DateField()
    receipt_url = models.URLField(null=True, blank=True)
    deposit_fee = models.DecimalField(
        max_digits=10, decimal_places=2, default=0)
    delivery_fee = models.DecimalField(
        max_digits=10, decimal_places=2, default=0)
    total_rent_price = models.DecimalField(
        max_digits=10, decimal_places=2, default=0)
    owner_code = models.CharField(
        max_length=10, null=True, blank=True)  # known for owner
    renter_code = models.CharField(
        max_length=10, null=True, blank=True)  # known for renter

    class Meta:
        constraints = [
            models.CheckConstraint(
                name="%(app_label)s_%(class)s_type_valid",
                check=models.Q(
                    order_status__in=ORDER_STATUS.values,
                    payment_method__in=PAYMENT_METHOD.values,
                ),
            )
        ]

    def __str__(self) -> str:
        return str(self.id)

    def save(self, *args, **kwargs):
        if not self.owner_code:
            self.owner_code = self.generate_random_code()
        if not self.renter_code:
            self.renter_code = self.generate_random_code()
        super().save(*args, **kwargs)

    def generate_random_code(self):
        # Generate a unique numeric project code with six digits
        code_length = 6
        code = ''.join(random.choices('0123456789', k=code_length))
        return code

    def has_user_rated_order(self, user):
        """
        Check if the user has rated any product in the order.
        """
        return self.order_rates.filter(
            creator=user, product=self.items.first().item).exists()
# @receiver(m2m_changed, sender=Order.items.through)
# def calculate_fields(sender, instance, action, **kwargs):
#     if action == 'post_add' or action == 'post_remove':
#         first_item = instance.items.first()  # Get the first item in the order
#         if first_item:
#             instance.total_rent_price = (
#                 instance.date_to - instance.date_from).days * first_item.item.rent_price
#             instance.deposit_fee = first_item.item.deposit_fee
#             # Calculate and assign values to deposit_fee and delivery_fee if needed
#             instance.save()


class OrderItem(TimeStampedModel):
    """database table for order items"""

    item = models.ForeignKey(
        Product, on_delete=models.CASCADE, related_name='item')
    quantity = models.IntegerField(default=1)
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    coupon = models.ForeignKey(
        Coupon, related_name='couponOrderItem', blank=True, null=True, on_delete=models.CASCADE)

    def get_total_item_price(self):
        return self.quantity * self.item.price

    def __str__(self) -> str:
        return self.item.name
