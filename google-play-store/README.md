# 📱 Google Play Store – Maʼlumotlarni tozalash va SQL tahlili

Ushbu loyiha Google Play Store ilovalari maʼlumotlarini tozalash, SQLite maʼlumotlar bazasiga yuklash va tahlil qilish uchun yozilgan.

## 📊 Dataset haqida

- **Manba**: [Kaggle – Google Play Store Apps](https://www.kaggle.com/lava18/google-play-store-apps)
- **Qatorlar**: 10 841 ta ilova
- **Ustunlar**: 13 ta
- **Davr**: 2018-yil avgust oyigacha
- **Tavsif**: Google Play Storeʼdagi ilovalar haqida maʼlumotlar (nomi, kategoriyasi, reytingi, oʻrnatishlar soni, hajmi, narxi va h.k.)

## 🎯 Loyihaning maqsadi

- Maʼlumotlarni tozalash orqali tahlilga yaroqli holatga keltirish
- SQL (SQLite) yordamida biznes savollariga javob berish
- Kategoriyalar, reyting, narx va hajm boʻyicha tahlil qilish
- Ilovalar bozori tendensiyalarini aniqlash

## 🧹 Tozalash bosqichlari (Python – pandas)

1. **Toʻliq dublikatlarni o‘chirish**
2. **App nomlarini standartlashtirish** – probel va registr farqlarini tozalash
3. **Category** – probellarni olib tashlash
4. **Size** – `"M"`, `"k"`, `"Varies with device"` ni MB ga aylantirish
5. **Installs** – `","` va `"+"` belgilarini olib tashlash, int ga o‘girish
6. **Price** – `$` belgisini olib tashlash, float ga o‘girish
7. **Type** – `"Free"`, `"Paid"` ga standartlashtirish
8. **Content Rating** – probellarni olib tashlash
9. **Genres** – birinchi janrni ajratib olish (`;` belgisi bo‘yicha)
10. **Last Updated** – `datetime` formatiga o‘tkazish
11. **Android Ver** – minimal versiyani ajratib olish
12. **Rating** – `NaN` larni mediana bilan to‘ldirish

## 🗄️ SQL so‘rovlari (SQLite)

| So‘rov | Tavsif |
|--------|--------|
| 1 | Kategoriyalar bo‘yicha ilovalar soni (Top 10) |
| 2 | Kategoriyalar bo‘yicha o‘rtacha reyting (Top 10) |
| 3 | Bepul va pull ilovalar reytingi |
| 4 | Eng ko‘p o‘rnatilgan 10 ta ilova |
| 5 | Hajm va reyting bog‘liqligi |

## 📈 Vizualizatsiya

- **Kategoriyalar bo‘yicha ilovalar soni** – gorizontal/vertikal ustunli diagramma
- **Reyting taqsimoti** – gistogramma va KDE
- **Bepul va pull ilovalar reytingi** – boxplot
- **Hajm va reyting bog‘liqligi** – scatter plot

## 📊 Asosiy biznes xulosalar

| Savol | Topilma | Tavsiya |
|-------|---------|----------|
| **Qaysi kategoriya eng ko‘p ilovaga ega?** | Family, Game, Tools | Ushbu kategoriyalarda raqobat yuqori, yangi ilovalar uchun niche (masalan, Education, Events) topish kerak. |
| **Eng yuqori reytingli kategoriyalar** | Events, Education, Parenting | Sifatli ilovalar ko‘proq, bu kategoriyalarga eʼtibor qaratish mumkin. |
| **Bepul va pull ilovalar reytingi** | Pull ilovalar reytingi biroz yuqoriroq | Pull ilovalar sifatliroq bo‘lishi mumkin. |
| **Eng ko‘p o‘rnatilgan ilovalar** | Facebook, WhatsApp, Instagram | Katta platformalar hukmron, yangi ilova uchun innovatsiya kerak. |
| **Hajm va reyting bog‘liqligi** | O‘rta hajmli ilovalar (10–50 MB) eng yuqori reytingga ega | Juda katta ilovalar reytingi past. |

## 📁 Loyiha tuzilishi
