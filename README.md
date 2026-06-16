# SQL + Python Loyihalari – Ma’lumotlarni tozalash va tahlil qilish

Ushbu repozitoriyada **Python** va **SQL** birgalikda ishlatilgan loyihalar to‘plami joylashgan. Har bir loyiha quyidagilarni namoyish etadi:

- Iflos (messy) ma’lumotlarni yuklash (CSV/Excel)
- **pandas** va **numpy** yordamida ma’lumotlarni tozalash
- Tozalangan ma’lumotlarni **SQLite** ma’lumotlar bazasiga saqlash
- **SQL so‘rovlari** orqali tahlil qilish (agregatsiya, filtrlash, guruhlash)
- **matplotlib** va **seaborn** orqali natijalarni vizualizatsiya qilish

## 📁 Repozitoriya tuzilishi

python-sql-projects/
│
├── .gitattributes                
├── README.md                      
│
├── airbnb_nyc/                   
│   ├── ma'lumotlar/               
│   ├── chiqish/                   
│   ├── README.md                  
│   ├── airbnb_cleaning.ipynb      
│   └── so'rovlar.sql              
│
└── online-retail-analysis/        
     ├── data/                      
     ├── notebook/                  
     ├── README.md                  
     └── requirements.txt           


## 🏠 Loyihalar

### 1. Airbnb NYC
- **Maqsad**: Airbnb NYC 2019 ma'lumotlarini tozalash va SQL yordamida tahlil qilish.
- **Dataset**: [AB_NYC_2019.csv](https://www.kaggle.com/datasets/dgomonov/new-york-city-airbnb-open-data)
- **Fayllar**:
  - `airbnb_cleaning.ipynb` – tozalash va tahlil notebooki
  - `so'rovlar.sql` – SQL so‘rovlar
  - `ma'lumotlar/` – asl ma'lumotlar
  - `chiqish/` – tozalangan natijalar

### 2. Online Retail Analysis
- **Maqsad**: Online Retail II datasetini tozalash va sotuv tahlilini o‘tkazish.
- **Dataset**: [Online Retail II](https://archive.ics.uci.edu/ml/datasets/Online+Retail+II)
- **Fayllar**:
  - `notebook/online_retail_cleaning.ipynb` – to‘liq tahlil notebooki
  - `data/` – asl ma'lumotlar
  - `requirements.txt` – kerakli kutubxonalar

## 🛠️ O‘rnatish va ishga tushirish

1. Repozitoriyani klonlash:
   ```bash
   git clone https://github.com/diloromsherzodovna/python-sql-projects.git
   cd python-sql-projects
