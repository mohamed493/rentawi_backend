from django.contrib.auth.admin import UserAdmin as BaseUserAdmin
from rentawi.models import *
from django.contrib import admin
from django.contrib.auth.forms import UserChangeForm
from django.utils.translation import ugettext_lazy as _

from rentawi.models.order import Order
from rentawi.models.product import Product
from django.urls import reverse

# class MyUserChangeForm(UserChangeForm):
#     """
#     handle the admin dashboard list fields
#     """
#     class Meta(UserChangeForm.Meta):
#         model = User


class UserAdmin(admin.ModelAdmin):

    # form = MyUserChangeForm
    list_display = ("email", "name", "is_active", "phone", "gender")
    list_filter = ("gender", "is_active")
    search_fields = ("email", "name")
    ordering = ("id",)


class OrderItemInline(admin.TabularInline):
    model = Order.items.through


class OrderAdmin(admin.ModelAdmin):
    inlines = [
        OrderItemInline,
    ]
    list_display = ("id", "user", "paied", "total", "payment_method")
    list_filter = ("paied", "payment_method")
    search_fields = ("total", "user__email")
    ordering = ("id",)


class UserRequestAdmin(admin.ModelAdmin):
    list_display = ("order_id", "from_user", "to_user", "request_status")
    list_filter = ("from_user", "request_status", "to_user")
    ordering = ("id",)

    def order_id(self, obj):
        return obj.order.id


class ProductAdmin(admin.ModelAdmin):
    list_display = (
        "name",
        "available_from",
        "available_to",
        "owner",
        "renter",
        "original_price",
        "rent_price",
        "product_status",
        "category",
        "ref_number",
    )
    list_filter = (
        "product_status",
        "category__title",
    )
    search_fields = ("name",)
    ordering = ("id",)


class ProductInline(admin.TabularInline):
    model = Product
    fields = (
        "name",
        "available_from",
        "available_to",
        "owner",
        "renter",
        "original_price",
        "rent_price",
        "product_status",
    )


class CategoryAdmin(admin.ModelAdmin):
    inlines = [
        ProductInline,
    ]
    list_display = ("title",)
    search_fields = ("title",)
    ordering = ("id",)


class StripeCardInfoAdmin(admin.ModelAdmin):
    list_display = (
        "user",
        "brand",
        "last_4",
    )
    list_filter = (
        "user",
        "brand",
    )
    search_fields = ("title",)
    ordering = ("id",)


class RateAdmin(admin.ModelAdmin):
    list_display = (
        "creator",
        "rate",
        "product",
    )
    list_filter = (
        "creator",
        "product",
    )
    search_fields = ("rate",)
    ordering = ("id",)


class AddressAdmin(admin.ModelAdmin):
    list_display = (
        "id",
        "longitude",
        "latitude",
        "city",
        "user"
    )
    list_filter = (
        "city",
        "longitude",
        "latitude",
    )
    search_fields = ("city",)
    ordering = ("id",)


class CollectMoneyRequestAdmin(admin.ModelAdmin):
    list_display = (
        "id",
        "user",
        "full_name",
        "ban_number",
        "bank_name",
        "amount"
    )
    list_filter = (
        "full_name",

    )
    search_fields = ("full_name",)
    ordering = ("id",)

    # def user_link(self, obj):
    #     """
    #     Generate a clickable link for the user field.
    #     """
    #     user = obj.user
    #     url = 'http://0.0.0.0:8000/admin/rentawi/user/'
    #    # url = reverse("admin:auth_user_change", args=[user.id])
    #     return '<a href="{}">{}</a>'.format(url, user.id)
    # user_link.short_description = "User"  # Set column header in admin interface
    # user_link.allow_tags = True  # Allow HTML in the method output
