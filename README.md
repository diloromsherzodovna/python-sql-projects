# SQL + Python Loyihalari – Ma’lumotlarni tozalash va tahlil qilish

Ushbu repozitoriyada **Python** va **SQL** birgalikda ishlatilgan loyihalar to‘plami joylashgan. Har bir loyiha quyidagilarni namoyish etadi:

- Iflos (messy) ma’lumotlarni yuklash (CSV/Excel)
- **pandas** va **numpy** yordamida ma’lumotlarni tozalash
- Tozalangan ma’lumotlarni **SQLite** ma’lumotlar bazasiga saqlash
- **SQL so‘rovlari** orqali tahlil qilish (agregatsiya, filtrlash, guruhlash)
- **matplotlib** va **seaborn** orqali natijalarni vizualizatsiya qilish

## 📁 Repozitoriya tuzilishi

sql-python-projects/
├── .gitignore
├── README.md
├── requirements.txt
├── airbnb_nyc/ # 1-loyiha
│ ├── data/
│ │ └── AB_NYC_2019.csv
│ ├── airbnb_cleaning.ipynb
│ ├── queries.sql
│ └── output/
│ ├── airbnb_cleaned.db
│ └── cleaned_AB_NYC_2019.csv
└── (keyingi loyihalar)
