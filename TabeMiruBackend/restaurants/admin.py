from django.contrib import admin
from .models import Restaurant, Review


@admin.register(Restaurant)
class RestaurantAdmin(admin.ModelAdmin):

    # Что показываем в списке ресторанов
    list_display = (
        "name",
        "category",
        "rating",
        "price",
        "is_featured",
        "is_popular",
        "is_active",
    )

    # Фильтры справа
    list_filter = (
        "category",
        "is_featured",
        "is_popular",
        "is_active",
    )

    # Поиск
    search_fields = (
        "name",
        "category",
        "address",
    )

    # Сортировка
    ordering = (
        "-rating",
        "name",
    )

    # Эти поля нельзя редактировать вручную
    readonly_fields = (
        "created_at",
        "updated_at",
    )


@admin.register(Review)
class ReviewAdmin(admin.ModelAdmin):

    # Что показываем в списке отзывов
    list_display = (
        "restaurant",
        "user",
        "rating",
        "created_at",
        "updated_at",
    )

    # Фильтры
    list_filter = (
        "rating",
        "created_at",
    )

    # Поиск
    search_fields = (
        "restaurant__name",
        "user__username",
        "text",
    )

    # Сначала новые отзывы
    ordering = (
        "-created_at",
    )

    # Даты автоматически создаются Django
    readonly_fields = (
        "created_at",
        "updated_at",
    )