from django.contrib.auth import authenticate
from django.contrib.auth.models import User
from django.db.models import Count
from django.shortcuts import get_object_or_404

from rest_framework.authtoken.models import Token

from rest_framework.decorators import (
    api_view,
    permission_classes
)

from rest_framework.permissions import (
    IsAuthenticated
)

from rest_framework.response import Response
from rest_framework import status

from .models import (
    UserProfile,
    Restaurant,
    Review,
    RestaurantPhoto
)

from .serializers import (
    UserSerializer,
    SignupSerializer,
    RestaurantSerializer,
    ReviewSerializer,
    RestaurantPhotoSerializer
)


# ============================================================
# AUTH
# ============================================================

@api_view(["POST"])
def signup(request):

    serializer = SignupSerializer(
        data=request.data
    )

    if not serializer.is_valid():

        return Response(
            serializer.errors,
            status=status.HTTP_400_BAD_REQUEST
        )

    user = serializer.save()

    Token.objects.get_or_create(
        user=user
    )

    token = Token.objects.get(
        user=user
    )

    UserProfile.objects.get_or_create(
        user=user
    )

    return Response(
        {
            "token": token.key,
            "user_id": user.id,
            "username": user.username,
            "name": user.first_name,
            "email": user.email
        },
        status=status.HTTP_201_CREATED
    )


@api_view(["POST"])
def login(request):

    username = request.data.get(
        "username"
    )

    password = request.data.get(
        "password"
    )

    if not username or not password:

        return Response(
            {
                "detail":
                "Username and password are required."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    user = authenticate(
        username=username,
        password=password
    )

    if user is None:

        return Response(
            {
                "detail":
                "Invalid username or password."
            },
            status=status.HTTP_401_UNAUTHORIZED
        )

    Token.objects.get_or_create(
        user=user
    )

    token = Token.objects.get(
        user=user
    )

    UserProfile.objects.get_or_create(
        user=user
    )

    return Response(
        {
            "token": token.key,
            "user_id": user.id,
            "username": user.username,
            "name": user.first_name,
            "email": user.email
        },
        status=status.HTTP_200_OK
    )


# ============================================================
# PROFILE
# ============================================================

@api_view(["GET", "PATCH"])
@permission_classes([IsAuthenticated])
def my_profile(request):

    user = request.user

    UserProfile.objects.get_or_create(
        user=user
    )

    if request.method == "GET":

        serializer = UserSerializer(
            user,
            context={
                "request": request
            }
        )

        return Response(
            serializer.data,
            status=status.HTTP_200_OK
        )

    serializer = UserSerializer(
        user,
        data=request.data,
        partial=True,
        context={
            "request": request
        }
    )

    if not serializer.is_valid():

        return Response(
            serializer.errors,
            status=status.HTTP_400_BAD_REQUEST
        )

    user = serializer.save()

    return Response(
        UserSerializer(
            user,
            context={
                "request": request
            }
        ).data,
        status=status.HTTP_200_OK
    )


# ============================================================
# PROFILE AVATAR
# ============================================================

@api_view(["PATCH"])
@permission_classes([IsAuthenticated])
def upload_avatar(request):

    profile, created = UserProfile.objects.get_or_create(
        user=request.user
    )

    avatar = request.FILES.get(
        "avatar"
    )

    if not avatar:

        return Response(
            {
                "detail":
                "Avatar is required."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    profile.avatar = avatar

    profile.save()

    serializer = UserSerializer(
        request.user,
        context={
            "request": request
        }
    )

    return Response(
        serializer.data,
        status=status.HTTP_200_OK
    )


# ============================================================
# CHANGE PASSWORD
# ============================================================

@api_view(["PATCH"])
@permission_classes([IsAuthenticated])
def change_password(request):

    current_password = request.data.get(
        "current_password"
    )

    new_password = request.data.get(
        "new_password"
    )

    if not current_password or not new_password:

        return Response(
            {
                "detail":
                "Current and new password are required."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    if not request.user.check_password(
        current_password
    ):

        return Response(
            {
                "detail":
                "Current password is incorrect."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    if len(new_password) < 8:

        return Response(
            {
                "detail":
                "New password must be at least 8 characters."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    request.user.set_password(
        new_password
    )

    request.user.save()

    return Response(
        {
            "detail":
            "Password changed successfully."
        },
        status=status.HTTP_200_OK
    )


# ============================================================
# RESTAURANTS
# ============================================================

@api_view(["GET"])
def restaurant_list(request):

    restaurants = (
        Restaurant.objects
        .filter(
            is_active=True
        )
        .annotate(
            review_count=Count(
                "reviews"
            )
        )
    )

    serializer = RestaurantSerializer(
        restaurants,
        many=True,
        context={
            "request": request
        }
    )

    return Response(
        serializer.data,
        status=status.HTTP_200_OK
    )


# ============================================================
# MY RESTAURANT
# ============================================================

@api_view(["GET"])
@permission_classes([IsAuthenticated])
def my_restaurant(request):

    restaurant = (
        Restaurant.objects
        .filter(
            owner=request.user,
            is_active=True
        )
        .annotate(
            review_count=Count(
                "reviews"
            )
        )
        .first()
    )

    if restaurant is None:

        return Response(
            {
                "detail":
                "Restaurant not found."
            },
            status=status.HTTP_404_NOT_FOUND
        )

    serializer = RestaurantSerializer(
        restaurant,
        context={
            "request": request
        }
    )

    return Response(
        serializer.data,
        status=status.HTTP_200_OK
    )


# ============================================================
# CREATE RESTAURANT
# ============================================================

@api_view(["POST"])
@permission_classes([IsAuthenticated])
def create_restaurant(request):

    # --------------------------------------------------------
    # ONE ACTIVE RESTAURANT PER USER
    # --------------------------------------------------------

    if Restaurant.objects.filter(
        owner=request.user,
        is_active=True
    ).exists():

        return Response(
            {
                "detail":
                "You already have a restaurant."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    serializer = RestaurantSerializer(
        data=request.data,
        context={
            "request": request
        }
    )

    if not serializer.is_valid():

        return Response(
            serializer.errors,
            status=status.HTTP_400_BAD_REQUEST
        )

    restaurant = serializer.save(
        owner=request.user
    )

    restaurant.update_rating()

    restaurant = (
        Restaurant.objects
        .filter(
            id=restaurant.id
        )
        .annotate(
            review_count=Count(
                "reviews"
            )
        )
        .first()
    )

    return Response(
        RestaurantSerializer(
            restaurant,
            context={
                "request": request
            }
        ).data,
        status=status.HTTP_201_CREATED
    )


# ============================================================
# UPDATE RESTAURANT
# ============================================================

@api_view(["PATCH"])
@permission_classes([IsAuthenticated])
def update_restaurant(request):

    restaurant = get_object_or_404(
        Restaurant,
        owner=request.user,
        is_active=True
    )

    serializer = RestaurantSerializer(
        restaurant,
        data=request.data,
        partial=True,
        context={
            "request": request
        }
    )

    if not serializer.is_valid():

        return Response(
            serializer.errors,
            status=status.HTTP_400_BAD_REQUEST
        )

    restaurant = serializer.save()

    restaurant.update_rating()

    restaurant = (
        Restaurant.objects
        .filter(
            id=restaurant.id
        )
        .annotate(
            review_count=Count(
                "reviews"
            )
        )
        .first()
    )

    return Response(
        RestaurantSerializer(
            restaurant,
            context={
                "request": request
            }
        ).data,
        status=status.HTTP_200_OK
    )


# ============================================================
# RESTAURANT IMAGE
# ============================================================

@api_view(["PATCH"])
@permission_classes([IsAuthenticated])
def update_restaurant_image(request):

    restaurant = get_object_or_404(
        Restaurant,
        owner=request.user,
        is_active=True
    )

    image = request.FILES.get(
        "image"
    )

    if not image:

        return Response(
            {
                "detail":
                "Image is required."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    restaurant.image = image

    restaurant.save(
        update_fields=[
            "image",
            "updated_at"
        ]
    )

    return Response(
        RestaurantSerializer(
            restaurant,
            context={
                "request": request
            }
        ).data,
        status=status.HTTP_200_OK
    )


# ============================================================
# RESTAURANT PHOTO
# ============================================================

@api_view(["POST"])
@permission_classes([IsAuthenticated])
def upload_restaurant_photo(request):

    restaurant = get_object_or_404(
        Restaurant,
        owner=request.user,
        is_active=True
    )

    image = request.FILES.get(
        "image"
    )

    if not image:

        return Response(
            {
                "detail":
                "Image is required."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    photo = RestaurantPhoto.objects.create(
        restaurant=restaurant,
        image=image
    )

    return Response(
        RestaurantPhotoSerializer(
            photo,
            context={
                "request": request
            }
        ).data,
        status=status.HTTP_201_CREATED
    )


# ============================================================
# REVIEWS
# ============================================================

@api_view(["GET", "POST"])
def restaurant_reviews(
    request,
    restaurant_id
):

    restaurant = get_object_or_404(
        Restaurant,
        id=restaurant_id,
        is_active=True
    )

    if request.method == "GET":

        reviews = (
            Review.objects
            .filter(
                restaurant=restaurant
            )
            .select_related(
                "user"
            )
            .order_by(
                "-created_at"
            )
        )

        return Response(
            ReviewSerializer(
                reviews,
                many=True,
                context={
                    "request": request
                }
            ).data,
            status=status.HTTP_200_OK
        )

    if not request.user.is_authenticated:

        return Response(
            {
                "detail":
                "Authentication required."
            },
            status=status.HTTP_401_UNAUTHORIZED
        )

    if Review.objects.filter(
        user=request.user,
        restaurant=restaurant
    ).exists():

        return Response(
            {
                "detail":
                "You have already reviewed this restaurant."
            },
            status=status.HTTP_400_BAD_REQUEST
        )

    serializer = ReviewSerializer(
        data=request.data,
        context={
            "request": request
        }
    )

    if not serializer.is_valid():

        return Response(
            serializer.errors,
            status=status.HTTP_400_BAD_REQUEST
        )

    review = serializer.save(
        user=request.user,
        restaurant=restaurant
    )

    restaurant.update_rating()

    return Response(
        ReviewSerializer(
            review,
            context={
                "request": request
            }
        ).data,
        status=status.HTTP_201_CREATED
    )


# ============================================================
# MY REVIEW
# ============================================================

@api_view(["PATCH", "DELETE"])
@permission_classes([IsAuthenticated])
def my_review(
    request,
    review_id
):

    review = get_object_or_404(
        Review,
        id=review_id,
        user=request.user
    )

    restaurant = review.restaurant

    if request.method == "PATCH":

        serializer = ReviewSerializer(
            review,
            data=request.data,
            partial=True,
            context={
                "request": request
            }
        )

        if not serializer.is_valid():

            return Response(
                serializer.errors,
                status=status.HTTP_400_BAD_REQUEST
            )

        review = serializer.save()

        restaurant.update_rating()

        return Response(
            ReviewSerializer(
                review,
                context={
                    "request": request
                }
            ).data,
            status=status.HTTP_200_OK
        )

    review.delete()

    restaurant.update_rating()

    return Response(
        status=status.HTTP_204_NO_CONTENT
    )


# ============================================================
# MY REVIEWS
# ============================================================

@api_view(["GET"])
@permission_classes([IsAuthenticated])
def my_reviews(request):

    reviews = (
        Review.objects
        .filter(
            user=request.user
        )
        .select_related(
            "restaurant"
        )
        .order_by(
            "-created_at"
        )
    )

    return Response(
        ReviewSerializer(
            reviews,
            many=True,
            context={
                "request": request
            }
        ).data,
        status=status.HTTP_200_OK
    )


# ============================================================
# DELETE MY RESTAURANT
# ============================================================

@api_view(["DELETE"])
@permission_classes([IsAuthenticated])
def delete_my_restaurant(request):

    restaurant = get_object_or_404(
        Restaurant,
        owner=request.user,
        is_active=True
    )

    # --------------------------------------------------------
    # SOFT DELETE
    # --------------------------------------------------------

    restaurant.is_active = False

    restaurant.save(
        update_fields=[
            "is_active",
            "updated_at"
        ]
    )

    return Response(
        status=status.HTTP_204_NO_CONTENT
    )