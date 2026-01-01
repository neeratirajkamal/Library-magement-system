# User Manual: Library Management System

**Version:** 1.0  
**Date:** 2026-01-01  
**Prepared For:** Library Administrators & Staff

---

## 1. Introduction
Welcome to the **Library Management System (LMS)**. This console-based application is designed to streamline the daily operations of a library. It allows librarians to efficiently manage the book inventory, maintain member records, and track the borrowing and returning of books in real-time.

## 2. Launching the Application
To access the system, locate the specific folder on your computer and double-click the `run_project.bat` file. This will open the secure terminal window.

**Startup Screen:**
```text
==========================================
Library Management System Launcher
==========================================
[1/2] Compiling source code...
Compilation successful.

[2/2] Starting application...
------------------------------------------

=== LIBRARY MANAGEMENT SYSTEM ===
1. Add New Book
2. View All Books
3. Search Books
4. Register Member
5. Borrow Book
6. Return Book
7. View Library Statistics
8. Exit

Enter your choice:
```

---

## 3. Managing Books

### 3.1 Adding a New Book
Use this feature to add new inventory to the library database.
1. Select option **1** from the main menu.
2. Enter the **ISBN** (International Standard Book Number).
3. Enter the **Title**, **Author**, and **Publication Year**.

**Example Workflow:**
```text
Enter your choice: 1

=== ADD NEW BOOK ===
Enter ISBN: 101
Enter Title: The King
Enter Author: Devin
Enter Year: 1957
Book added successfully.
```

### 3.2 Viewing All Books
To see a complete list of all books and their status (Available vs. Borrowed).
1. Select option **2**.

**System Output:**
```text
Enter your choice: 2

=== ALL BOOKS ===
Total books: 5
--------------------------------------------------------------------------------
ISBN: 9780134685991 | Title: Effective Java   | Author: Joshua Bloch | Available
ISBN: 101           | Title: The King         | Author: Devin        | Available
ISBN: 123456789     | Title: Asian            | Author: lotius       | Available
...
```

### 3.3 Searching for Books
Find a specific book by Title or Author.
1. Select option **3**.
2. Type a keyword (e.g., "King").

**System Output:**
```text
Enter your choice: 3

=== SEARCH BOOKS ===
Enter title or author to search: The King
Found 1 matches:
ISBN: 101 | Title: The King | Author: Devin | Year: 1957 | Available
```

---

## 4. Member Management

### 4.1 Registering a New Member
Before a user can borrow a book, they must be registered.
1. Select option **4**.
2. Assign a unique **Member ID** and enter their **Name**.

**Example Workflow:**
```text
Enter your choice: 4

=== REGISTER MEMBER ===
Enter Member ID: MEM005
Enter Name: Raj Kamal
Member registered successfully.
```

---

## 5. Circulation (Borrowing & Returning)

### 5.1 Borrowing a Book
1. Select option **5**.
2. Enter the **Book ISBN** you wish to check out.
3. Enter the **Member ID** of the person borrowing it.

*Note: The system identifies if a book is already borrowed or if the member does not exist.*

**Example Workflow:**
```text
Enter your choice: 5

=== BORROW BOOK ===
Enter Book ISBN: 101
Enter Member ID: MEM005
Book borrowed successfully.
```

### 5.2 Returning a Book
1. Select option **6**.
2. Enter the **Book ISBN**.
3. The system marks the book as returned and available for the next person.

---

## 6. Reports

### 6.1 Library Statistics
Get a quick overview of the library's health.
1. Select option **7**.

**System Output:**
```text
Enter your choice: 7

=== LIBRARY STATISTICS ===
Total Books: 5
Available Books: 4
Borrowed Books: 1
Registered Members: 4
```

---

## 7. Data Storage
All data is automatically saved to secure text files (`books.txt` and `members.txt`) in the `data/` folder. This ensures that no records are lost when the application is closed.

---

**End of Document**
