# 🍔 TastUp – Online Food Delivery Web Application

TastUp is a Java-based online food delivery web application that allows customers to explore restaurants, browse menus, add food items to their cart, and place orders conveniently.

## 🚀 Features

### Customer

- User registration and login
- Browse restaurants and food menus
- View food item details and prices
- Add, update, and remove cart items
- Place orders using Cash on Delivery (COD)
- View order details and order status
- Manage profile and delivery address

### Admin

- Admin login
- Manage restaurant and menu information
- Manage customer orders
- Update order status

## 🛠️ Technologies Used

- **Backend:** Java 17, JDBC, Servlets, JSP
- **Frontend:** HTML, CSS
- **Database:** MySQL
- **Server:** Apache Tomcat 10.1
- **IDE:** Eclipse
- **Architecture:** MVC (Model-View-Controller)

## 🏗️ Project Architecture

The application follows the MVC architecture.

- **Model:** Represents application data and entities.
- **View:** JSP pages display the user interface.
- **Controller:** Servlets handle HTTP requests and application flow.
- **DAO:** Handles database operations using JDBC.
- **Database:** MySQL stores user, restaurant, menu, and order information.

## 🔄 Application Flow

1. Customer registers or logs in.
2. Customer explores available restaurants.
3. Customer selects food items and adds them to the cart.
4. Customer proceeds to checkout.
5. Customer places an order using COD.
6. The application saves order information in MySQL.
7. Customer can view order details and status.

## ⚙️ Requirements

- JDK 17
- Eclipse IDE
- Apache Tomcat 10.1
- MySQL Server
- MySQL Connector/J

## ▶️ How to Run

1. Clone this repository.
2. Import the project into Eclipse as an existing project.
3. Configure Apache Tomcat 10.1 in Eclipse.
4. Create the required MySQL database and tables.
5. Configure database connection details in the application.
6. Add the MySQL Connector/J library.
7. Run the project on Tomcat.

## 🔐 Configuration

Configure your database credentials and email settings using environment variables. Do not commit passwords or other sensitive credentials to GitHub.

## 👨‍💻 Developer

**Ranjithkumar P**

GitHub: [ranjithkumar-77](https://github.com/ranjithkumar-77)

---

⭐ If you find this project useful, consider giving it a star!
