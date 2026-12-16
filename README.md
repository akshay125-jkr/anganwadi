# Diet & Nutrition Awareness Tool for Anganwadi Children

A simple, child-friendly 2nd-year BTech community project website built using **HTML, CSS, JavaScript, Java (JSP & Servlets), and MySQL**.

---

## Project Folder Structure

```text
anganwadi-nutrition-portal/
├── database/
│   └── anganwadi_db.sql
├── src/
│   └── main/
│       ├── java/com/anganwadi/
│       │   ├── db/DBConnection.java
│       │   ├── model/Child.java
│       │   └── servlet/ChildServlet.java
│       └── webapp/
│           ├── css/style.css
│           ├── js/script.js
│           ├── images/
│           │   ├── healthy-indian-meal.jpg
│           │   ├── fresh-fruits.jpg
│           │   └── fresh-vegetables.jpg
│           ├── WEB-INF/
│           │   ├── lib/   <-- Put mysql-connector-j JAR here
│           │   └── web.xml
│           ├── index.html
│           ├── child-details.html
│           ├── child-details.jsp
│           ├── meal-planner.html
│           ├── nutrition-awareness.html
│           └── about.html
└── README.md
```

---

## Step 1: Setup MySQL Database

1. Open **MySQL Workbench** or **MySQL Command Line Client**.
2. Run the SQL script in `database/anganwadi_db.sql` (or copy and run these commands):
   ```sql
   CREATE DATABASE IF NOT EXISTS anganwadi_db;
   USE anganwadi_db;

   CREATE TABLE IF NOT EXISTS child_details (
       id INT AUTO_INCREMENT PRIMARY KEY,
       child_name VARCHAR(100) NOT NULL,
       age DOUBLE NOT NULL,
       gender VARCHAR(20) NOT NULL,
       weight DOUBLE NOT NULL,
       height DOUBLE NOT NULL,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );
   ```
3. Open `src/main/java/com/anganwadi/db/DBConnection.java` and update `USER` and `PASSWORD` to match your MySQL username and password.

---

## Step 2: Download MySQL JDBC Driver

1. Download **MySQL Connector/J** (`mysql-connector-j-8.x.x.jar` or `9.x.x.jar`) from the official MySQL website.
2. Copy the `.jar` file into `src/main/webapp/WEB-INF/lib/`.

---

## Step 3A: How to Run in Eclipse IDE (with Apache Tomcat 9)

1. Install **Eclipse IDE for Enterprise Java and Web Developers** and **Apache Tomcat 9**.
2. In Eclipse, go to **File -> New -> Dynamic Web Project**.
3. Give Project Name: `AnganwadiNutrition` (make sure Content directory is `src/main/webapp` and Target runtime is **Apache Tomcat v9.0**).
4. Copy the `src/` folder contents from this project into your Eclipse project.
5. Make sure `mysql-connector-j-*.jar` is inside `src/main/webapp/WEB-INF/lib/` (Eclipse automatically adds jars in `WEB-INF/lib` to the Web App Libraries).
6. Right-click the project -> **Run As -> Run on Server -> Apache Tomcat v9.0**.
7. Open your browser at:
   `http://localhost:8080/AnganwadiNutrition/`

> **Note if using Apache Tomcat 10 or 11:** Tomcat 10+ uses `jakarta.servlet.*` instead of `javax.servlet.*`. In `ChildServlet.java`, simply change the 4 `import javax.servlet...` lines to `import jakarta.servlet...`.

---

## Step 3B: How to Run in IntelliJ IDEA (with Apache Tomcat 9)

1. Open **IntelliJ IDEA (Ultimate)** -> **File -> Open** and select the `anganwadi-nutrition-portal` folder.
2. Go to **File -> Project Structure -> Modules**:
   - Mark `src/main/java` as **Sources**.
   - Add **Web** facet pointing Web Resource Directory to `src/main/webapp` and Deployment Descriptor to `src/main/webapp/WEB-INF/web.xml`.
3. Under **Project Structure -> Libraries**, add:
   - Your **Tomcat 9 `lib/servlet-api.jar`**
   - Your **`mysql-connector-j-*.jar`** inside `src/main/webapp/WEB-INF/lib/`.
4. Under **Project Structure -> Artifacts**, create a **Web Application: Exploded** artifact and verify `mysql-connector-j-*.jar` is inside `WEB-INF/lib`.
5. Click **Add Configuration -> + -> Tomcat Server -> Local**, select your Tomcat 9 directory, go to the **Deployment** tab, and add the Web Application artifact.
6. Click **Run** and open:
   `http://localhost:8080/`
