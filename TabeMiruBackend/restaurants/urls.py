from django.conf import settings
from django.conf.urls.static import static
from django.urls import path

from .views import (
    login,
    signup,
    my_profile,
    upload_avatar,
    change_password,
    restaurant_list,
    my_restaurant,
    create_restaurant,
    update_restaurant,
    update_restaurant_image,
    delete_my_restaurant,
    restaurant_reviews,
    upload_restaurant_photo,
    my_review,
    my_reviews
)


urlpatterns = [

    # ========================================================
    # AUTH
    # ========================================================

    path(
        "login/",
        login,
        name="login"
    ),

    path(
        "signup/",
        signup,
        name="signup"
    ),

    # ========================================================
    # PROFILE
    # ========================================================

    path(
        "profile/",
        my_profile,
        name="my-profile"
    ),

    path(
        "profile/avatar/",
        upload_avatar,
        name="upload-avatar"
    ),

    path(
        "password/",
        change_password,
        name="change-password"
    ),

    # ========================================================
    # RESTAURANTS
    # ========================================================

    path(
        "",
        restaurant_list,
        name="restaurant-list"
    ),

    path(
        "my/",
        my_restaurant,
        name="my-restaurant"
    ),

    path(
        "create/",
        create_restaurant,
        name="create-restaurant"
    ),

    path(
        "update/",
        update_restaurant,
        name="update-restaurant"
    ),

    path(
        "update/image/",
        update_restaurant_image,
        name="update-restaurant-image"
    ),

    path(
        "delete/",
        delete_my_restaurant,
        name="delete-my-restaurant"
    ),

    path(
        "my/photos/",
        upload_restaurant_photo,
        name="upload-restaurant-photo"
    ),

    # ========================================================
    # REVIEWS
    # ========================================================

    path(
        "<int:restaurant_id>/reviews/",
        restaurant_reviews,
        name="restaurant-reviews"
    ),

    path(
        "reviews/",
        my_reviews,
        name="my-reviews"
    ),

    path(
        "reviews/<int:review_id>/",
        my_review,
        name="my-review"
    ),
]


# ============================================================
# MEDIA FILES — DEVELOPMENT ONLY
# ============================================================

if settings.DEBUG:

    urlpatterns += static(
        settings.MEDIA_URL,
        document_root=settings.MEDIA_ROOT
    )