from django.contrib.auth.models import User
from restaurants.models import Restaurant, Review


test_data = {
    "Café 1991": [
        (5, "Juda yaxshi joy ekan. Taomlari mazali, atmosfera ham yoqimli."),
        (4, "Xizmat yaxshi, ovqat ham mazali. Faqat biroz kutdik."),
        (4, "Oila bilan kelish uchun yaxshi joy. Menga yoqdi."),
        (5, "Atmosferasi juda chiroyli. Taomlari ham yaxshi ekan."),
        (3, "Umuman yomon emas, lekin xizmat biroz sekinroq bo'ldi."),
    ],

    "Novikov Cafe": [
        (5, "Juda yaxshi restoran. Taomlari mazali va atmosfera juda yoqimli."),
        (5, "Xizmat juda yaxshi, xodimlar ham muloyim."),
        (4, "Joy juda chiroyli, taomlari ham menga yoqdi."),
        (5, "Do'stlar bilan kelib juda yaxshi vaqt o'tkazdik."),
        (4, "Atmosferasi zo'r, taomlari sifatli ekan."),
        (5, "Juda yoqimli joy. Yana albatta kelaman."),
        (4, "Umuman olganda yaxshi restoran, tavsiya qilaman."),
    ],

    "Afsona": [
        (5, "Juda chiroyli restoran. Taomlari ham mazali ekan."),
        (5, "Xizmat juda yaxshi bo'ldi. Yana kelamiz."),
        (4, "Ovqatlari yaxshi, joyi ham shinam."),
        (4, "Do'stlar bilan kelib yaxshi vaqt o'tkazdik."),
        (5, "Menga ayniqsa atmosfera va xizmat yoqdi."),
        (4, "Narxlari biroz balandroq, lekin sifati yaxshi."),
    ],

    "Socials": [
        (5, "Taomlari juda mazali, xizmat ham yaxshi."),
        (4, "Yaxshi restoran, atmosfera yoqimli."),
        (5, "Juda yoqdi. Ayniqsa taomlari yaxshi ekan."),
        (4, "Do'stlar bilan kelish uchun yaxshi joy."),
        (5, "Xizmat a'lo darajada bo'ldi."),
        (3, "Yomon emas, lekin odam ko'p edi."),
        (4, "Taomlari yaxshi, yana kelish mumkin."),
        (5, "Juda yaxshi joy. Hammasi yoqdi."),
        (4, "Atmosferasi yaxshi, ovqatlari ham mazali."),
        (5, "Umuman olganda juda yaxshi taassurot qoldirdi."),
    ],

    "Sette": [
        (4, "Yaxshi joy ekan, taomlari menga yoqdi."),
        (5, "Xizmat yaxshi va atmosfera juda yoqimli."),
    ],

    "Yaponamama": [
        (5, "Sushi va boshqa taomlari juda mazali ekan."),
        (5, "Yapon taomlarini yaxshi ko'raman, bu joy menga yoqdi."),
        (4, "Taomlari yaxshi, xizmat ham yomon emas."),
        (5, "Juda mazali. Yana albatta kelaman."),
        (4, "Atmosferasi yaxshi va taomlari sifatli."),
        (5, "Do'stlar bilan kelib juda yaxshi vaqt o'tkazdik."),
        (4, "Umuman olganda yaxshi restoran, tavsiya qilaman."),
    ],
}


users = [
    ("Jasur", "Karimov"),
    ("Madina", "Abdullayeva"),
    ("Sardor", "Raximov"),
    ("Dilnoza", "Yusupova"),
    ("Bekzod", "Tursunov"),
    ("Shahnoza", "Ismoilova"),
    ("Azizbek", "Qodirov"),
    ("Malika", "Ergasheva"),
    ("Diyor", "Nazarov"),
    ("Sevinch", "Hamidova"),
    ("Muhammadali", "Saidov"),
    ("Zarina", "Aliyeva"),
    ("Oybek", "Rustamov"),
    ("Nilufar", "Abdurasulova"),
    ("Temur", "Usmonov"),
    ("Madina", "Karimova"),
    ("Abror", "Yuldashev"),
    ("Shahzoda", "Kamilova"),
    ("Ibrohim", "Rahmonov"),
    ("Mohira", "Toshpulatova"),
]


created_users = []

for first_name, last_name in users:

    username = (
        f"{first_name.lower()}_{last_name.lower()}"
        .replace("'", "")
    )

    user, created = User.objects.get_or_create(
        username=username,
        defaults={
            "first_name": first_name,
            "last_name": last_name,
            "email": f"{username}@test.tabemiru.local",
        }
    )

    if created:
        user.set_password("Test12345!")
        user.save()

    created_users.append(user)


user_index = 0


for restaurant_name, reviews in test_data.items():

    restaurant = Restaurant.objects.filter(
        name__iexact=restaurant_name
    ).first()

    if not restaurant:

        print(
            f"❌ Restaurant not found: {restaurant_name}"
        )

        continue

    print(
        f"\n🍽️ {restaurant.name}"
    )

    for rating, text in reviews:

        user = created_users[
            user_index % len(created_users)
        ]

        user_index += 1

        review, created = Review.objects.get_or_create(
            restaurant=restaurant,
            user=user,
            defaults={
                "rating": rating,
                "text": text,
            }
        )

        if created:

            print(
                f"  ✅ {user.first_name} "
                f"{user.last_name}: {rating}/5"
            )

        else:

            print(
                f"  ⚠️ Already exists: "
                f"{user.first_name} "
                f"{user.last_name}"
            )


print()
print("================================")
print("✅ TEST REVIEWS CREATED")
print("================================")