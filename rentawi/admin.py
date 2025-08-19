from django.contrib import admin
from django.apps import apps
from rentawi.models import *
from rentawi.utils.wallet_transaction_admin import TransactionAdmin, WalletAdmin, BannerAdmin, ProdAdmin, ImageAdmin


def autoregister(*app_list: str) -> None:
    """
    register all databse models in the admin dashboard
    """
    for app in app_list:
        for model_name, model in apps.get_app_config(app).models.items():
            if "_" not in model_name:
                if globals().get(model.__name__ + "Admin"):
                    admin.site.register(
                        model, globals().get(model.__name__ + "Admin"))
                else:
                    if model is Wallet:
                        admin.site.register(model, WalletAdmin)
                    if model is Transaction:
                        admin.site.register(model, TransactionAdmin)
                    if model is Banner:
                        admin.site.register(model, BannerAdmin)
                    if model is Image:
                        admin.site.register(model, ImageAdmin)

                    if model is Product:
                        admin.site.register(model, ProdAdmin)

                    admin.site.register(model)


autoregister("rentawi")

# admin.site.index_template = 'admin/my_custom_index.html'
# admin.autodiscover()
