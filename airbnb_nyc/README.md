# Airbnb NYC 2019 – Data Cleaning & SQL Analysis

## Manba
[Kaggle – AB_NYC_2019](https://www.kaggle.com/datasets/dgomonov/new-york-city-airbnb-open-data)

## Tozalash bosqichlari
- `price` – 0 va 1000 dan yuqori qiymatlar mediana bilan to‘ldiriladi.
- `last_review` – datetime formatiga o‘tkaziladi.
- `reviews_per_month` – NaN → 0.
- `name`, `host_name` – bo‘sh qiymatlar to‘ldiriladi.
- Kategoriyalar – probel va registr tozalanadi.
- Geolokatsiya – Nyu-York chegarasidan tashqaridagi nuqtalar o‘chiriladi.
- `minimum_nights` – 365 dan katta qiymatlar mediana bilan to‘ldiriladi.
- `number_of_reviews` – manfiy qiymatlar 0.
- `calculated_host_listings_count` – 0 yoki manfiy → 1.
- Qisman dublikatlar (`id`, `host_id`, `name`) o‘chiriladi.

## SQL so‘rovlari (`queries.sql`)
1. Tumanlar bo‘yicha o‘rtacha narx
2. Eng ko‘p sharhlangan 5 listing
3. Xona turi bo‘yicha statistikalar
4. Eng band (kam mavjud) listinglar

## Ishga tushirish
```bash
jupyter notebook airbnb_cleaning.ipynb