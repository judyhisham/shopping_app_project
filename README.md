## DressMeUp

## 📌 Project Overview
DressMeUp is a stylish and modern mobile app designed for women’s clothing shopping.  
It offers users a visually appealing way to browse the latest fashion collections, add items to their cart, and explore exclusive offers — all within a clean, responsive design.  
The app includes secure authentication, smooth animations, and a well-organized UI built with Flutter widgets.

---

## 🚀 Features

### 1️⃣ Aesthetic Welcome Screen
- Static Intro Widget featuring stylish women's fashion imagery
- **AppBar** as a title with elegant design
- Two images in a row (1 local + 1 online) showcasing women's clothing
- **Font:** Suwannaphum-Regular (custom size, bold, colored)
- All elements centered with balanced spacing
- Two buttons:  
  - **Sign Up** → Leads to sign-up form  
  - **Sign In** → Leads to sign-in form

### 2️⃣ Sign Up / Sign In to Access the App
#### Sign-Up Form:
- Full Name (First letter uppercase)
- Email (must include `@`)
- Password (min. 6 characters)
- Confirm Password (must match password)
- On success: Dialog `"Account created successfully"` → **Close** → Navigates to shopping home.

#### Sign-In Form:
- Email (must include `@`)
- Password (min. 6 characters)
- On success: Dialog `"Account sign-in successfully"` → **Close** → Navigates to shopping home.

### 3️⃣ Smooth Animated Navigation
- Fade-out effect on sign-up/sign-in pages
- Fade-in effect to Shopping Home Screen

### 4️⃣ Interactive Shopping Home Screen
- **AppBar** titled “Our Products” focusing on the latest women's fashion
- Horizontal **PageView** showcasing featured women's clothing collections
- **GridView** (2 per row) for product cards including:
  - Product image (women’s clothing items)
  - Product title
  - Add to Cart icon → Shows SnackBar: `"Item added to the cart"`
- **Hot Offers** section:
  - Built with `ListView.builder` (5 vertical items)
  - Each includes image + description of exclusive deals on women's apparel

---


## 🛠 Setup Instructions
1. **Clone the Repository**

   ```bash
   git clone https://github.com/judyhisham/shopping_app_project.git
   ```
2. **Navigate into the project folder:**
   
```bash
cd shopping_app_project
```
3. **Install dependencies:**

```bash
flutter pub get
```
4. **Run the app:**

```bash
flutter run
```










   git clone https://github.com/judyhisham/shopping_app_project.git

