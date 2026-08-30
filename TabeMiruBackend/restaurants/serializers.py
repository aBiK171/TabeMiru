from rest_framework import serializers
from django.contrib.auth.models import User

from .models import (
    UserProfile,
    Restaurant,
    Review,
    RestaurantPhoto
)


# ============================================================
# USER PROFILE
# ============================================================

class UserSerializer(
    serializers.ModelSerializer
):

    avatar_url = serializers.SerializerMethodField()

    class Meta:

        model = User

        fields = [
            "id",
            "username",
            "email",
            "first_name",
            "last_name",
            "avatar_url"
        ]

        read_only_fields = [
            "id",
            "avatar_url"
        ]

    def get_avatar_url(
        self,
        obj
    ):

        try:

            profile = obj.profile

        except UserProfile.DoesNotExist:

            return None

        if not profile.avatar:

            return None

        request = self.context.get(
            "request"
        )

        if request:

            return request.build_absolute_uri(
                profile.avatar.url
            )

        return profile.avatar.url

    def validate_username(
        self,
        value
    ):

        value = value.strip()

        if not value:

            raise serializers.ValidationError(
                "Username cannot be empty."
            )

        queryset = User.objects.filter(
            username__iexact=value
        )

        if self.instance:

            queryset = queryset.exclude(
                id=self.instance.id
            )

        if queryset.exists():

            raise serializers.ValidationError(
                "Username already exists."
            )

        return value


# ============================================================
# SIGN UP
# ============================================================

class SignupSerializer(
    serializers.Serializer
):

    username = serializers.CharField(
        max_length=150
    )

    password = serializers.CharField(
        write_only=True,
        min_length=8
    )

    email = serializers.EmailField(
        required=False,
        allow_blank=True
    )

    name = serializers.CharField(
        max_length=150
    )

    def validate_username(
        self,
        value
    ):

        value = value.strip()

        if not value:

            raise serializers.ValidationError(
                "Username cannot be empty."
            )

        if User.objects.filter(
            username__iexact=value
        ).exists():

            raise serializers.ValidationError(
                "Username already exists."
            )

        return value

    def validate_name(
        self,
        value
    ):

        value = value.strip()

        if not value:

            raise serializers.ValidationError(
                "Name cannot be empty."
            )

        return value

    def create(
        self,
        validated_data
    ):

        name = validated_data.pop(
            "name"
        )

        user = User.objects.create_user(
            username=validated_data["username"],
            password=validated_data["password"],
            email=validated_data.get(
                "email",
                ""
            ),
            first_name=name
        )

        # Create profile automatically

        UserProfile.objects.get_or_create(
            user=user
        )

        return user


# ============================================================
# RESTAURANT PHOTO
# ============================================================

class RestaurantPhotoSerializer(
    serializers.ModelSerializer
):

    image = serializers.SerializerMethodField()

    class Meta:

        model = RestaurantPhoto

        fields = [
            "id",
            "restaurant",
            "image",
            "created_at"
        ]

        read_only_fields = [
            "id",
            "restaurant",
            "image",
            "created_at"
        ]

    def get_image(
        self,
        obj
    ):

        if not obj.image:

            return None

        request = self.context.get(
            "request"
        )

        if request:

            return request.build_absolute_uri(
                obj.image.url
            )

        return obj.image.url


# ============================================================
# RESTAURANT
# ============================================================

class RestaurantSerializer(
    serializers.ModelSerializer
):

    image = serializers.SerializerMethodField()

    photos = RestaurantPhotoSerializer(
        many=True,
        read_only=True
    )

    owner = serializers.PrimaryKeyRelatedField(
        read_only=True
    )

    review_count = serializers.IntegerField(
        read_only=True
    )

    class Meta:

        model = Restaurant

        fields = [
            "id",
            "owner",
            "name",
            "image",
            "photos",
            "category",
            "price",
            "rating",
            "address",
            "latitude",
            "longitude",
            "phone",
            "website",
            "opening_time",
            "closing_time",
            "description",
            "is_featured",
            "is_popular",
            "is_active",
            "created_at",
            "updated_at",
            "review_count"
        ]

        read_only_fields = [
            "id",
            "owner",
            "rating",
            "review_count",
            "created_at",
            "updated_at"
        ]

    def get_image(
        self,
        obj
    ):

        if not obj.image:

            return ""

        request = self.context.get(
            "request"
        )

        if request:

            return request.build_absolute_uri(
                obj.image.url
            )

        return obj.image.url


# ============================================================
# REVIEW
# ============================================================

class ReviewSerializer(
    serializers.ModelSerializer
):

    username = serializers.CharField(
        source="user.username",
        read_only=True
    )

    user_name = serializers.SerializerMethodField()

    class Meta:

        model = Review

        fields = [
            "id",
            "user",
            "username",
            "user_name",
            "restaurant",
            "rating",
            "text",
            "created_at",
            "updated_at"
        ]

        read_only_fields = [
            "id",
            "user",
            "username",
            "user_name",
            "restaurant",
            "created_at",
            "updated_at"
        ]

    def get_user_name(
        self,
        obj
    ):

        if obj.user.first_name:

            return obj.user.first_name

        return obj.user.username