from django.db import models
from django.contrib.auth.models import (
    AbstractBaseUser,
    BaseUserManager,
    PermissionsMixin,
)
from rentawi.utils.image_name import ChangeImageName
from rent import settings
import stripe
from django.utils import timezone
from dateutil.relativedelta import relativedelta
from django_otp.oath import TOTP
from phonenumber_field.modelfields import PhoneNumberField
from django.utils.translation import gettext_lazy as _

stripe.api_key = settings.STRIPE_API_KEY


class UserManager(BaseUserManager):
    def create_user(self, email, password=None, **extra_fields):
        """Creates and saves a new User"""
        if not email:
            raise ValueError("Users must have email address")
        user = self.model(email=email, **extra_fields)
        user.set_password(password)
        user.stripe_customer_id = stripe.Customer.create()["id"]
        user.save(using=self._db)
        return user

    def create_superuser(self, email, password):
        """Creates and saves a new super user"""
        user = self.create_user(email, password)
        user.is_staff = True
        user.is_superuser = True
        user.verified = True
        user.save(using=self._db)

        return user


class Gender_Types(models.TextChoices):
    MALE = "M", "M"
    FEMALE = "F", "F"


class User(AbstractBaseUser, PermissionsMixin):
    """Custom user model that supports using email instead of username"""

    email = models.EmailField(max_length=255, unique=True)
    name = models.CharField(max_length=255)
    is_active = models.BooleanField(default=True)
    is_staff = models.BooleanField(default=False)
    phone = PhoneNumberField(
        null=True,
        blank=True,
        unique=True,
        help_text=_("Required. Phone number with country code."),
        error_messages={"unique": _(
            "A user with that phone number already exists.")},
    )
    avatar = models.ImageField(
        upload_to=ChangeImageName("users"), null=True, blank=True
    )
    gender = models.CharField(
        max_length=5, choices=Gender_Types.choices, null=True, blank=True
    )
    stripe_customer_id = models.CharField(max_length=256)
    verified = models.BooleanField(default=False)
    allow_notifications = models.BooleanField(default=True)
    birth_date = models.DateField(null=True, blank=True)

    def otp_object(self, token):
        return TOTP(key=token, step=300, digits=6)

    objects = UserManager()

    USERNAME_FIELD = "email"

    class Meta:
        constraints = [
            models.CheckConstraint(
                name="%(app_label)s_%(class)s_gender_valid",
                check=models.Q(gender__in=Gender_Types.values),
            ),
        ]


class Address(models.Model):
    """database table for user addresses"""

    longitude = models.FloatField(blank=True, null=True)
    latitude = models.FloatField(blank=True, null=True)
    city = models.CharField(max_length=256, blank=True, null=True)
    is_default = models.BooleanField(default=False)
    user = models.ForeignKey(
        User, on_delete=models.CASCADE, related_name='addresses')

    class Meta:
        verbose_name = "Address"
        verbose_name_plural = "Addresses"

    def __str__(self) -> str:
        return str(self.id)


class Timeotp(models.Model):
    created = models.DateTimeField(auto_now_add=True)
    user = models.ForeignKey(
        User, on_delete=models.CASCADE, related_name="one_time_passwords"
    )
    key = models.CharField("hexa key", max_length=250, blank=True, null=True)
    verified = models.BooleanField(default=False)

    @property
    def is_expired(self):
        now = timezone.localtime(timezone.now())
        expiry = self.created + relativedelta(minutes=15)

        return now > expiry
