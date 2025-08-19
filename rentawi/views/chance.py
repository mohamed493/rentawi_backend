from rest_framework import generics, status, serializers, permissions
from rest_framework.response import Response
from rentawi.models.chance import Chance, ChanceImage
from rentawi.serializers.chance import (
    AddChanceSerializer,
    ChanceSerializer,
    ChanceImageSerializer,
)
from rest_framework.parsers import MultiPartParser, FormParser
from django.db import transaction
from rentawi.utils.helpers import modify_input_for_multiple_files_chance
from django_filters.rest_framework import DjangoFilterBackend
from rest_framework import filters
from django.contrib import messages


class ChanceView(generics.ListAPIView):
    serializer_class = ChanceSerializer
    queryset = Chance.objects.filter(verified=True).order_by("-created_at")
    filter_backends = [filters.SearchFilter, DjangoFilterBackend]
    search_fields = ["name", "description"]
    permission_classes = [
        permissions.AllowAny,
    ]


class ChanceDetailView(generics.GenericAPIView):
    serializer_class = ChanceSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    def get(self, request, id):
        try:
            chance = Chance.objects.get(id=id)
        except:
            return Response(
                "no available chance with this id!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = ChanceSerializer(chance, context={"request": request})
        return Response(serializer.data)


class AddChanceView(generics.GenericAPIView):
    serializer_class = AddChanceSerializer

    def post(self, request, *args, **kwargs):
        name = request.data.get('name')

        # Check if a Chance with the provided name already exists
        chance = Chance.objects.filter(name=name).first()
        if chance:
            if not chance.users.filter(id=request.user.id).exists():
                # Chance with the same name exists; update the count and add the user
                chance.count += 1
                chance.users.add(request.user)
                chance.save()
        else:
            # Create a new Chance
            serializer = self.get_serializer(data=request.data)
            serializer.is_valid(raise_exception=True)
            chance = serializer.save()
            chance.users.add(request.user)
          # Include JavaScript code in the response to trigger the notification
         #   messages.success(request, 'chance has been created')

        return Response(
            AddChanceSerializer(chance, context={"request": request}).data,
            status=status.HTTP_201_CREATED if not chance.pk else status.HTTP_200_OK
        )


class AddChanceImageView(generics.GenericAPIView):
    parser_classes = (MultiPartParser, FormParser)
    serializer_class = ChanceImageSerializer

    @transaction.atomic
    def post(self, request, *args, **kwargs):
        chance = request.data["chance"]

        # converts querydict to original dict
        images = dict((request.data).lists())["image"]
        flag = 1
        arr = []
        for img_name in images:
            modified_data = modify_input_for_multiple_files_chance(
                chance, img_name)
            file_serializer = ChanceImageSerializer(data=modified_data)

            if file_serializer.is_valid():
                file_serializer.save()
                arr.append(file_serializer.data)
            else:
                flag = 0

        if flag == 1:
            return Response(arr, status=status.HTTP_201_CREATED)
        else:
            return Response(arr, status=status.HTTP_400_BAD_REQUEST)
