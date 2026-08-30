from django.db import models
from django.db.models import Avg
from django.contrib.auth.models import User


# ============================================================
# USER PROFILE
# ============================================================

class UserProfile(models.Model):

    user = models.OneToOneField(
        User,
        on_delete=models.CASCADE,
        related_name="profile"
    )

    avatar = models.ImageField(
        upload_to="avatars/",
        blank=True,
        null=True
    )

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    updated_at = models.DateTimeField(
        auto_now=True
    )

    def __str__(self):

        return f"{self.user.username} profile"


# ============================================================
# RESTAURANT
# ============================================================

class Restaurant(models.Model):

    owner = models.ForeignKey(
        User,
        on_delete=models.CASCADE,
        related_name="restaurants",
        null=True,
        blank=True
    )

    name = models.CharField(
        max_length=150
    )

    image = models.ImageField(
        upload_to="restaurants/",
        blank=True,
        null=True
    )

    category = models.CharField(
        max_length=50
    )

    price = models.CharField(
        max_length=10,
        blank=True
    )

    rating = models.DecimalField(
        max_digits=3,
        decimal_places=1,
        default=3.5
    )

    address = models.CharField(
        max_length=255
    )

    latitude = models.FloatField(
        default=0
    )

    longitude = models.FloatField(
        default=0
    )

    phone = models.CharField(
        max_length=30,
        blank=True
    )

    website = models.URLField(
        blank=True
    )

    opening_time = models.TimeField(
        null=True,
        blank=True
    )

    closing_time = models.TimeField(
        null=True,
        blank=True
    )

    description = models.TextField(
        blank=True
    )

    is_featured = models.BooleanField(
        default=False
    )

    is_popular = models.BooleanField(
        default=False
    )

    is_active = models.BooleanField(
        default=True
    )

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    updated_at = models.DateTimeField(
        auto_now=True
    )

    class Meta:

        constraints = [
            models.UniqueConstraint(
                fields=["owner"],
                condition=models.Q(is_active=True),
                name="one_active_restaurant_per_user"
            )
        ]

    def update_rating(self):

        average = self.reviews.aggregate(
            average=Avg("rating")
        )["average"]

        if average is None:

            self.rating = 3.5

        else:

            self.rating = max(
                3.0,
                round(float(average), 1)
            )

        self.save(
            update_fields=["rating"]
        )

    def __str__(self):

        return self.name


# ============================================================
# RESTAURANT PHOTO
# ============================================================

class RestaurantPhoto(models.Model):

    restaurant = models.ForeignKey(
        Restaurant,
        on_delete=models.CASCADE,
        related_name="photos"
    )

    image = models.ImageField(
        upload_to="restaurants/gallery/"
    )

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    class Meta:

        ordering = [
            "created_at"
        ]

    def __str__(self):

        return f"{self.restaurant.name} photo"


# ============================================================
# REVIEW
# ============================================================

class Review(models.Model):

    user = models.ForeignKey(
        User,
        on_delete=models.CASCADE
    )

    restaurant = models.ForeignKey(
        Restaurant,
        on_delete=models.CASCADE,
        related_name="reviews"
    )

    rating = models.PositiveSmallIntegerField()

    text = models.TextField(
        blank=True
    )

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    updated_at = models.DateTimeField(
        auto_now=True
    )

    class Meta:

        constraints = [
            models.UniqueConstraint(
                fields=[
                    "user",
                    "restaurant"
                ],
                name="one_review_per_user_per_restaurant"
            )
        ]

    def __str__(self):

        return (
            f"{self.user.username} - "
            f"{self.restaurant.name}"
        )