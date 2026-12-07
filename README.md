# 🌍 Wanderlust Adventures

**Wanderlust Adventures** is a Java-based Tourism Management System developed using **Java Swing, JDBC, and MySQL**. It provides a centralized platform for exploring destinations, managing travel packages, planning budgets, and accessing essential travel utilities.

## ✨ Features

- 🔐 **User Authentication** – Secure login and registration using PBKDF2 password hashing.
- 🌎 **Destination Explorer** – Explore tourist attractions, admission fees, and seasons across 70+ countries and cities.
- ✈️ **Travel Packages** – Browse, search, filter, update, and manage travel packages with itineraries and PDF vouchers.
- 🌌 **Constellation Map** – Visualize selected travel packages as animated expedition nodes.
- 🌤️ **Best Time to Visit** – View climate information, ideal travel periods, and crowd density.
- 💰 **Budget Splitter** – Manage multi-currency expenses and calculate individual travel costs.
- 🎒 **Packing List Generator** – Generate destination-based packing checklists.
- 🛂 **Visa Checklist** – View visa categories, processing times, and required documents.
- 💱 **Currency Converter** – Convert currencies using INR-based exchange rates.
- 🕒 **World Time Converter** – Convert IST to international time zones.
- 🗺️ **Maps & 360° View** – Explore locations using OpenStreetMap and Google Maps.
- 🌐 **Language Translator** – Translate text using Google Translate.

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Java 17+ | Programming Language |
| Java Swing / AWT | User Interface |
| MySQL 8.x | Database |
| JDBC | Database Connectivity |
| Maven | Build Management |
| PBKDF2 & SecureRandom | Password Security |

## 🗄️ Database Structure

The application uses three MySQL databases:

- `places` – Stores tourist attractions and admission fees.
- `seasons` – Stores destination seasons and timings.
- `tourism_packages` – Stores user accounts, travel packages, and itineraries.

## 🚀 Getting Started

**Prerequisites:** Java JDK 17+, MySQL Server 8.x, and Maven.

1. Clone the repository:

   ```bash
   git clone https://github.com/YOUR-USERNAME/Tourism-Management-System.git
   ```

2. Navigate to the project folder:

   ```bash
   cd Tourism-Management-System
   ```

3. Create the required MySQL databases and import the provided SQL files.

4. Configure your database credentials in the application.

5. Build the project:

   ```bash
   mvn clean install
   ```

6. Run the main Java class from your IDE.

## 🔐 Security

- PBKDF2WithHmacSHA256 password hashing.
- Unique random salts using SecureRandom.
- Prepared SQL statements.
- Database transactions for package operations.
- Environment-based database credentials.

## 🔮 Future Enhancements

- Online travel and hotel booking.
- Payment gateway integration.
- Live weather and currency updates.
- AI-powered travel recommendations.
- Mobile application support.

## 🌱 Sustainable Tourism

The project promotes responsible tourism and aligns with UN Sustainable Development Goals related to economic growth, sustainable communities, climate action, and global partnerships.

## 👩‍💻 Author

Developed as a Java-based Tourism Management System project.

---

⭐ **If you like this project, don't forget to give it a star!**

**Wanderlust Adventures – Explore More. Worry Less. Travel Better!** 🌍✈️