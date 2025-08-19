from django.contrib import admin

from rentawi.models.product import Image


class WalletAdmin(admin.ModelAdmin):
    list_display = ('user', 'available_balance',
                    'total_balance', 'suspended_balance')
    search_fields = ('user_email_icontains',)


class TransactionAdmin(admin.ModelAdmin):
    list_display = ('wallet', 'transaction_type',
                    'payment_method', 'amount', 'created_at')


class BannerAdmin(admin.ModelAdmin):
    readonly_fields = ['img_preview']


class ImageAdmin(admin.ModelAdmin):
    readonly_fields = ['img_preview']


class PictureInline(admin.StackedInline):
    model = Image
    # readonly_fields = ['img_preview']


class ProdAdmin(admin.ModelAdmin):
    inlines = [PictureInline]
