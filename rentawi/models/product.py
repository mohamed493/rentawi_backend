import uuid
from rentawi.models.stripe_info import StripeCardInfo
from rentawi.utils.random_text import get_random_string
from .abstracts import TimeStampedModel
from django.db import models
from django.contrib.auth import get_user_model
from rentawi.utils.image_name import ChangeImageName
from .category import Category
from .user import Address
from django.utils.html import mark_safe


class PRODUCT_STATUS(models.TextChoices):
    INREVIEW = "INREVIEW", "INREVIEW"
    AVAILABLE = "AVAILABLE", "AVAILABLE"
    REQUESTED = "REQUESTED", "REQUESTED"
    SHIPPED = "SHIPPED", "SHIPPED"
    DELIVERED = "DELIVERED", "DELIVERED"
    RETURNED = "RETURNED", "RETURNED"


class INSURANCE_OPTION(models.TextChoices):
    INSURANCE_DEPOSIT = "INSURANCE_DEPOSIT", "INSURANCE_DEPOSIT"
    SUPERVISION_BY_HIMSELF = "SUPERVISION_BY_HIMSELF", "SUPERVISION_BY_HIMSELF"
    DEPOSIT_AND_SUPERVISION_BY_HIMSELF = (
        "DEPOSIT_AND_SUPERVISION_BY_HIMSELF",
        "DEPOSIT_AND_SUPERVISION_BY_HIMSELF",
    )


class DELIVERY_METHOD(models.TextChoices):
    I_WILL_DELIVER = "I_WILL_DELIVER", "I_WILL_DELIVER"
    USE_RENTAWI = "USE_RENTAWI", "USE_RENTAWI"


class SIZE(models.TextChoices):
    FASHION = "FASHION", "FASHION"
    SMALL = "SMALL", "SMALL"
    MEDIUM = "MEDIUM", "MEDIUM"
    LARGE = "LARGE", "LARGE"
    CUSTOM = "CUSTOM", "CUSTOM"


class PRODUCT_USE(models.TextChoices):
    NEW = "NEW", "NEW"
    USED = "USED", "USED"


class Product(TimeStampedModel):
    """database table for products"""

    name = models.CharField(max_length=256)
    description = models.TextField()
    available_from = models.DateTimeField(auto_now_add=False)
    available_to = models.DateTimeField(auto_now_add=False)
    ref_number = models.CharField(
        max_length=10, default=uuid.uuid4().hex[:8].upper(), editable=False
    )
    owner = models.ForeignKey(
        get_user_model(), on_delete=models.CASCADE, related_name="owner"
    )
    renter = models.ForeignKey(
        get_user_model(),
        on_delete=models.CASCADE,
        related_name="renter",
        blank=True,
        null=True,
    )
    original_price = models.FloatField(default=0)
    rent_price = models.FloatField(default=0)
    address = models.ForeignKey(
        Address, on_delete=models.SET_NULL, null=True, blank=True
    )
    product_status = models.CharField(
        max_length=256, choices=PRODUCT_STATUS.choices, default=PRODUCT_STATUS.INREVIEW
    )
    insurance_option = models.CharField(
        max_length=256,
        choices=INSURANCE_OPTION.choices,
        default=INSURANCE_OPTION.INSURANCE_DEPOSIT,
    )
    product_delivery_method = models.CharField(
        max_length=256,
        choices=DELIVERY_METHOD.choices,
        default=DELIVERY_METHOD.USE_RENTAWI,
    )
    product_use = models.CharField(
        max_length=256,
        choices=PRODUCT_USE.choices,
        default=PRODUCT_USE.NEW,
    )
    size = models.CharField(
        max_length=256, choices=SIZE.choices, null=True, blank=True)
    category = models.ForeignKey(
        Category, on_delete=models.CASCADE, related_name="product_category"
    )
    delivery_inside_fee = models.FloatField(default=0)
    delivery_outside_fee = models.FloatField(default=0)
    deposit_fee = models.FloatField(default=0)
    length = models.DecimalField(
        default=0, decimal_places=2, max_digits=5, null=True, blank=True
    )
    width = models.DecimalField(
        default=0, decimal_places=2, max_digits=5, null=True, blank=True
    )
    height = models.DecimalField(
        default=0, decimal_places=2, max_digits=5, null=True, blank=True
    )
    payment = models.ForeignKey(
        StripeCardInfo, on_delete=models.SET_NULL, blank=True, null=True
    )
    accept_cash = models.BooleanField(
        default=False
    )
    # picture = models.ManyToManyField(
    #     Image, blank=True)

    # coupon = models.ForeignKey(Coupon, blank=True, null=True, on_delete=models.SET_NULL)

    # payment
    # rates
    # # @property
    # def is_rented(self):
    #     """
    #     Computed property to check if the product is currently rented.
    #     """
    #     rent_periods = self.rent_periods.all()  # Get all associated rent periods
    #     total_rent_days = sum((period.end_date - period.start_date).days + 1 for period in rent_periods)
    #     available_period_days = (self.available_to - self.available_from).days + 1
    #     self.rented=total_rent_days > 0 and total_rent_days >= available_period_days
    #     return total_rent_days > 0 and total_rent_days >= available_period_days

    class Meta:
        constraints = [
            models.CheckConstraint(
                name="%(app_label)s_%(class)s_type_valid",
                check=models.Q(
                    product_status__in=PRODUCT_STATUS.values,
                    insurance_option__in=INSURANCE_OPTION.values,
                    product_delivery_method__in=DELIVERY_METHOD.values,
                    size__in=SIZE.values,
                    product_use__in=PRODUCT_USE.values,
                ),
            )
        ]

    def __str__(self) -> str:
        return self.name


class Image(TimeStampedModel):
    """database model to save images"""

    product = models.ForeignKey(Product, on_delete=models.CASCADE, null=True)
    image = models.ImageField(upload_to=ChangeImageName("products"))

    def img_preview(self):  # new
        return mark_safe(f'<img src = "{self.image.url}" width = "300"/>')

    def __str__(self):
        return self.product.name if self.product else "test"
