from twilio.rest import Client
from django_otp.util import random_hex
from rentawi.models.user import Timeotp
from rent import settings

account_sid = settings.TWILIO_SID
auth_token = settings.TWILIO_TOKEN
client = Client(account_sid, auth_token)


class SmsProvider:
    def send_sms(self, message, phone_number):
        message = client.messages.create(
            body=message, from_=settings.TWILIO_PHONE, to=phone_number
        )
        if message.status != "failed":
            return "sent successfully", 200
        else:
            return message.error_message, 400

    def send_otp(self, user):
        phone_number = user.phone
        key = random_hex(20).encode().decode()
        time_otp = Timeotp.objects.create(user=user, key=key)
        time_otp.save()
        totp = user.otp_object(time_otp.key.encode())
        token = format(
            totp.token(),
            "06d",  # to make sure it returns 6 digits, event if the first one is zero
        )
        self.send_sms(
            message=f"Your OTP code is {token}", phone_number=str(phone_number)
        )

    def verify_otp(self, user):
        latest_otp_obj = user.one_time_passwords.latest("created")
        if latest_otp_obj.verified or latest_otp_obj.is_expired:
            return False
        if not latest_otp_obj:
            return False
        else:
            latest_otp_obj.verified = True
            latest_otp_obj.save()
            return True
