# Console-Based Library Management System

## Project Description
A Java console application for managing library operations including book tracking, member management, and borrowing system with file-based data persistence. The system allows librarians to perform essential tasks such as adding books, registering members, and handling the borrowing and returning of books, with all data saved to text files to ensure it persists between sessions.

## Features
- **Book Management**: Add, view, and search for books by title or author.
- **Member Management**: Register new library members and track their activity.
- **Borrowing System**: Borrow and return books with availability tracking.
- **Data Persistence**: Automatically saves and loads data using `books.txt` and `members.txt`.
- **Statistics**: Generate reports on total books, available books, borrowed books, and registered members.
- **Input Validation**: Robust handling of user input to prevent errors.

## Technical Details
This project demonstrates key OOP principles and Java features:
- **Encapsulation**: All class fields are private with public getters and setters.
- **File I/O**: uses `BufferedReader` and `BufferedWriter` for reading and writing data.
- **Collections**: Uses `ArrayList` to manage dynamic lists of books and members.
- **Stream API**: Utilizes Java Streams for efficient searching and filtering.
- **Exception Handling**: Manages I/O errors and invalid inputs gracefully.

## Code Structure
```
week3-library-system/
├── src/
│   └── main/
│       └── java/
│           └── library/
│               ├── Main.java        # Entry point and menu system
│               ├── Library.java     # Core business logic
│               ├── Book.java        # Domain class for Book
│               ├── Member.java      # Domain class for Member
│               └── FileHandler.java # Handles persistence logic
├── data/
│   ├── books.txt       # Data store for books
│   └── members.txt     # Data store for members
└── README.md           # Project documentation
```

## Setup and Installation

### Prerequisites
- Java Development Kit (JDK) 8 or higher.

### How to Run
1. Open your terminal or command prompt.
2. Navigate to the project root directory (`week3-library-system`).
3. Compile the source code:
   ```bash
   javac -d bin src/main/java/library/*.java
   ```
4. Run the application:
   ```bash
   java -cp bin library.Main
   ```

## Sample Menu
```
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

## Screenshots
*(Note: Since this is a console application, the "screenshots" are text-based representations of the output)*

**Viewing All Books:**
```
=== ALL BOOKS ===
Total books: 3
--------------------------------------------------------------------------------
ISBN: 9780134685991 | Title: Effective Java | Author: Joshua Bloch | Year: 2018 | Available
ISBN: 9781617294945 | Title: Spring in Action | Author: Craig Walls | Year: 2020 | Borrowed by: MEM001
ISBN: 9781492052205 | Title: Fluent Python | Author: Luciano Ramalho | Year: 2021 | Available
```

**Library Statistics:**
```
=== LIBRARY STATISTICS ===
Total Books: 3
Available Books: 2
Borrowed Books: 1
Registered Members: 3
```

## Meeting Technical Requirements
- **Encapsulation**: Classes `Book` and `Member` use private fields.
- **File I/O**: `FileHandler` class manages reading from and writing to text files in the `data/` directory.
- **ArrayLists**: `Library` class uses `List<Book>` and `List<Member>` implementation.
- **Console Menu**: `Main` class implements a `while(true)` loop with a switch statement for navigation.
- **Exception Handling**: `try-catch` blocks are used for file operations and integer parsing.
