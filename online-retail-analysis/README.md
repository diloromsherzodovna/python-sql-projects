# 🛒 Online Retail – Ma’lumotlarni tozalash va SQL tahlili

Ushbu loyiha **2009–2011-yillar** oralig‘ida Buyuk Britaniyada ro‘yxatdan o‘tgan, do‘konsiz onlayn savdo kompaniyasining haqiqiy tranzaksiya ma'lumotlari (**Online Retail II** dataset) asosida tayyorlangan. Loyiha davomida ma’lumotlar tozalandi, SQLite ma’lumotlar bazasiga yuklandi va bir qator biznes savollariga javob berildi.

## 📊 Dataset haqida

- **Manba**: [UCI Machine Learning Repository – Online Retail II](https://archive.ics.uci.edu/ml/datasets/Online+Retail+II)
- **Qatorlar**: 1 067 371 ta tranzaksiya qatori
- **Ustunlar**: `Invoice`, `StockCode`, `Description`, `Quantity`, `InvoiceDate`, `Price`, `Customer ID`, `Country`
- **Davr**: 2009-yil dekabridan 2011-yil dekabrigacha
- **Tavsif**: Kompaniya asosan sovg‘a va bezak buyumlarini ulgurji va chakana sotadi.

## 🎯 Loyihaning maqsadi

- Ma’lumotlarni tozalash orqali tahlilga yaroqli holatga keltirish
- SQL (SQLite) yordamida biznes savollariga javob berish
- Vaqt, mahsulot va geografik jihatdan savdo tahlilini amalga oshirish
- Mavsumiylik, mijoz segmentatsiyasi va asosiy daromad manbalarini aniqlash

## 🧹 Tozalash bosqichlari (Python – pandas)

1. **To‘liq dublikatlarni o‘chirish**
2. **Bekor qilingan buyurtmalarni** (`Invoice` da `'C'` bilan boshlangan) alohida ajratib olish va asosiy to‘plamdan olib tashlash
3. **Faqat haqiqiy sotuvlarni** olish (`Quantity > 0` va `Price > 0`)
4. `Description` dagi bo‘sh qiymatlarni `'Unknown'` bilan to‘ldirish
5. `Customer ID` dagi bo‘sh qiymatlarni `'Guest'` bilan to‘ldirish
6. Noto‘g‘ri `StockCode` larni (faqat 5 xonali raqamlardan iborat bo‘lmaganlarni) olib tashlash
7. `Invoice` + `StockCode` + `Customer ID` bo‘yicha qisman dublikatlarni o‘chirish
8. **`TotalPrice`** (`Quantity * Price`) ustunini qo‘shish
9. `InvoiceDate` dan `Year`, `Month`, `Day`, `Hour`, `Weekday` kabi vaqt xususiyatlarini ajratish
10. Mamlakat nomlarini standartlashtirish (`.strip().str.title()`)

## 🗄️ SQL so‘rovlari (SQLite)

Quyidagi so‘rovlar `sales` jadvali ustida bajariladi:

| So‘rov | Tavsif |
|--------|--------|
| 1 | Mamlakatlar bo‘yicha umumiy daromad (Top 10) |
| 2 | Oylik daromad dinamikasi (mavsumiylik tahlili) |
| 3 | Eng ko‘p sotilgan 10 ta mahsulot (miqdor bo‘yicha) |
| 4 | Eng katta summalarga ega 10 ta buyurtma (Invoice bo‘yicha) |
| 5 | Hafta kunlari bo‘yicha daromad (ish kunlari vs dam olish) |

Barcha so‘rovlar notebook ichida `pd.read_sql()` orqali bajariladi va natijalar jadval ko‘rinishida chiqariladi.

## 📈 Vizualizatsiya

- **Oylik daromad grafigi** – vaqt bo‘yicha tendensiya va mavsumiylik
- **Eng ko‘p sotilgan 10 ta mahsulot** – gorizontal ustunli diagramma
- **Eng katta daromadli 15 ta davlat** – logarifmik shkalada (farqlarni yaxshiroq ko‘rsatish uchun)

## 📁 Loyiha tuzilishi
