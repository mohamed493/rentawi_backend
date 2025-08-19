import logging
from typing import cast
from rent import settings
import requests, uuid, json
from rest_framework import status
from rest_framework.response import Response
from rentawi.models.user import User


def authenticate():
    url = "https://api.tryoto.com/rest/v2/refreshToken"
    headers = {}
    payload = json.dumps({"refresh_token": settings.REFRESH_TOKEN})
    response = requests.request("POST", url, headers=headers, data=payload)
    logging.warning(f"==============================>{response.json()}")
    token = response.json()["access_token"]
    return token


def check_oto_delivery_fees(order):
    url = "https://api.tryoto.com/rest/v2/checkOTODeliveryFee"
    headers = {
        "Authorization": f"Bearer {authenticate()}",
        "Accept": "application/json",
    }
    payload = json.dumps(
        {
            "originCity": order.items.first().item.user.address.city,
            "destinationCity": order.address.city,
        }
    )
    response = requests.request("POST", url, headers=headers, data=payload)
    return Response(response.json(), response.status_code)


def call_otto_delivery_api():
    url = "https://api.tryoto.com/rest/v2/availableCities"
    headers = {
        "Authorization": f"Bearer {authenticate()}",
        "Accept": "application/json",
    }
    payload = json.dumps({"limit": 3})
    response = requests.request("POST", url, headers=headers, data=payload)
    return Response(response.json(), response.status_code)
from django.core.cache import cache

def check_oto_available_cities():
    # Check if the response is cached
    cached_response = cache.get('oto_cities')

    if cached_response is not None:
        # Return the cached response
        return cached_response

    # Call the API to get the cities
    cities = call_otto_delivery_api()

    # Cache the response for 1 hour
    cache.set('oto_cities', cities, timeout=3600)

    # Return the cities
    return cities

def get_all_delivery_companies():
    url = "https://api.tryoto.com/rest/v2/dcList"
    headers = {
        "Authorization": f"Bearer {authenticate()}",
        "Accept": "application/json",
    }
    payload = {}
    response = requests.request("GET", url, headers=headers, data=payload)
    return Response(response.json(), response.status_code)


class OtoPipeline:
    def __init__(self) -> None:
        pass

    def handle_order(self, order, request, payment_method):
        return self.authenticate(order, request, payment_method)

    def authenticate(self, order, request, payment_method):
        token = authenticate()
        return self.create_pickup_location(order, request, token, payment_method)

    def create_pickup_location(self, order, request, token, payment_method):
        user = cast(User, request.user)

        url = "https://api.tryoto.com/rest/v2/createPickupLocation"
        headers = {
            "Authorization": f"Bearer {token}",
            "Accept": "application/json",
        }
        payload = json.dumps(
            {
                "code": uuid.uuid4().hex[0:5],
                "name": user.name,
                "mobile": str(user.phone),
                "address": order.address.city,
                "contactName": user.name,
                "contactEmail": user.email,
                "lat": float(order.address.latitude),
                "lon": float(order.address.longitude),
                "city": order.address.city,
            }
        )


        response = requests.request("POST", url, headers=headers, data=payload)
        logging.warning(f"============================== pick up location is: {response.json()}")
        pickupLocationCode = response.json()["pickupLocationCode"]

        return self.create_order(pickupLocationCode, order, token, user, payment_method)

    def create_order(self, pickupLocationCode, order, token, user, payment_method):
        url = "https://api.tryoto.com/rest/v2/createOrder"
        headers = {
            "Authorization": f"Bearer {token}",
            "Accept": "application/json",
        }
        if payment_method == "paid":
            amount_due = 0
        else:
            amount_due = order.total

        order_items = []
        for order_item in list(order.items.all()):
            item_data = {
                "name": order_item.item.name,
                "price": float(order_item.item.rent_price),
                "quantity": order_item.quantity,
                "sku": f"product_{uuid.uuid4().hex[0:7]}",
            }
            order_items.append(item_data)

        payload = json.dumps(
            {
                "orderId": order.id,
                "pickupLocationCode": pickupLocationCode,
                "createShipment": "true",
                "payment_method": payment_method,
                "amount": float(order.total),
                "amount_due": float(amount_due),
                "currency": "SAR",
                "customer": {
                    "name": user.name,
                    "mobile": str(user.phone),
                    "address": order.address.city,
                    "district": "Al Hamra",
                    "city": order.address.city,
                    "country": "SA",
                },
                "items": order_items,
            }
        )
        response = requests.request("POST", url, headers=headers, data=payload)
        print(response.json())
        logging.warning(f"============================== order response is: {response.json()}")
        if response.ok:
            order_id = response.json()["otoId"]
            return Response(
                f"order created successfully",
                status=status.HTTP_201_CREATED,
            )
        return Response("can't create order", status=status.HTTP_400_BAD_REQUEST)

def track_order(order):
    url = "https://api.tryoto.com/rest/v2/orderStatus"
    payload = json.dumps({"orderId": order.id})
    headers = {
        "Authorization": f"Bearer {authenticate()}",
        "Accept": "application/json",
    }
    response = requests.request("POST", url, headers=headers, data=payload)
    return Response(response.json(), response.status_code)


def cancel_order(order):
    url = "https://api.tryoto.com/rest/v2/cancelOrder"
    payload = json.dumps({"orderId": order.id})
    headers = {
        "Authorization": f"Bearer {authenticate()}",
        "Accept": "application/json",
    }
    response = requests.request("POST", url, headers=headers, data=payload)
    return Response(response.json(), response.status_code)


def order_receipt(order):
    url = f"https://api.tryoto.com/rest/v2/print/{order.id}"
    payload = {}
    headers = {
        "Authorization": f"Bearer {authenticate()}",
        "Accept": "application/json",
    }
    response = requests.request("GET", url, headers=headers, data=payload)
    return Response(response.json(), response.status_code)
