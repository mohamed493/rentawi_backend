from rentawi.models.product import Product
from .abstracts import TimeStampedModel
from django.db import models
from django.contrib.auth import get_user_model
from django.db.models.signals import post_save


class Cart(TimeStampedModel):
    """database table for cart"""

    user = models.OneToOneField(get_user_model(), on_delete=models.CASCADE)
    items = models.ManyToManyField("CartItem")

    def get_cart_total(self):
        total = 0
        for cart_item in self.items.all():
            total += cart_item.get_total_item_price()
        return total

    def __str__(self) -> str:
        return self.user.email


def create_cart(sender, **kwargs):
    """create a function to create a cart just create a user"""
    if kwargs["created"]:
        Cart.objects.create(user=kwargs["instance"])


post_save.connect(create_cart, sender=get_user_model())


class CartItem(TimeStampedModel):
    """database table for cart items"""

    item = models.ForeignKey("rentawi.Product", on_delete=models.CASCADE)
    quantity = models.IntegerField(default=1)

    def get_total_item_price(self):
        return self.quantity * self.item.rent_price

    def __str__(self) -> str:
        return self.item.name


class Coupon(TimeStampedModel):
    """database table for coupons"""
    user = models.ForeignKey(
        get_user_model(), on_delete=models.CASCADE, related_name="couponOwner",
        blank=True,null=True
    )
    text = models.CharField(max_length=10, unique=True)
    amount = models.IntegerField(null=True, blank=True)# how many time this coupon could be used
    percentage = models.DecimalField(
        max_digits=4, decimal_places=2, null=True, blank=True
    )
    uses = models.IntegerField(default=0)
    expire_date = models.DateField()
    expired = models.BooleanField(default=False)
    products = models.ManyToManyField(Product, related_name='coupons', blank=True)

    def __str__(self) -> str:
        return str(self.text)
