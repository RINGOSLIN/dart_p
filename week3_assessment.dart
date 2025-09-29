import 'dart:io';
//Book class
class Book {
  String title;
  String author;
  int year;
  bool isBorrowed;
    
    // constructor
    Book(this.title, this.author, this.year) : 
    isBorrowed = false;

    //Method to borrow  Book
    void borrowBook(){
      if (isBorrowed){
        throw Exception("The is is borrowed.");
      } else {
        isBorrowed = true;
      }
    }
//method to return book
void returnBook(){
  isBorrowed = false; 
}
}

class Library {
  List<Book> books = [];

  //Method to add a new book
  void addBook(Book book){
    books.add(book);
  }

  // method to search books by title
  List<Book> searchByTitle(String keyword){
    List<Book> result =[];
    for (var book in books) {
      if 
      (book.title.toLowerCase().contains(keyword.toLowerCase())) {
        result.add(book);
      }
    }
    return result;
  }
  //Method to list available books (not boorowed)
  List<Book> listAvailableBooks(){
    List<Book> availableBooks = [];
      for(var book in books) {
        if (book.isBorrowed){
          availableBooks.add(book);
        }
      }
      return availableBooks;
  }

}

    void main() {
      // Create  a library
      var library = Library();
      // Add books to librry
      library.addBook(Book("Connect to correct", 
      "wendy Ologe", 2021));
      library.addBook(Book("Discipline is not an emergency", 
      "wendy Ologe", 2023));
      library.addBook(Book("How to love your child more",
       "wendy Ologe", 2022));
       library.addBook(Book("The Boy and his Emotions", 
       "Ebuka and Ruth Ede", 2025));
       library.addBook(Book("Body Boundarys for Boys", 
       "Ebuka and Ruth Ede", 2025));

       //Start an infinite loop
       while (true){
        print('\nLibrary Menu:');
        print("1. List available books");
        print("2. Search book by title");
        print("3. Borrow a book");
        print("4. Return a book");
        print("5. Exit");
        stdout.write("Enter your chioce");
        String choice = stdin.readLineSync()?? "";

        switch (choice) {
          case "1":
          //List available books
          var availableBooks = 
          library.listAvailableBooks();
          if (availableBooks.isEmpty){
            print("No available books.");
          } else {
            for (var book in availableBooks){
              print("${book.title} by ${book.author}(${book.year})");
            }
    
            
        }
          break;

          case "2":
          stdout.write("Enter title keyword to search:");
          String keyword = stdin.readLineSync()!;
          var foundBooks = library.searchByTitle(keyword);
          if (foundBooks.isEmpty){
            print("No books found with that title.");
          } else {
            for (var book in foundBooks) {
              print("${book.title}, by ${book.author} (${book.year})");
            }
          }
          break;

          case "3":
          // Borrow a book
          stdout.write("Enter the title of the book you want to boorow:");
          String borrowTitle = 
          stdin.readLineSync()!;
          var foundBorrowBook =
          library.searchByTitle(borrowTitle);
          if (foundBorrowBook.isEmpty){
            print("No book found with that title.");
          } else {
            try {
              foundBorrowBook[0].borrowBook();
              print("You have borrowed '${foundBorrowBook[0].title}'.");
              } catch (e) {
              print(e);
              }

            }
            break;

            case "4":
            //Return a book
            stdout.write("Enter the title of the book you want to return:");
            String returnTitle = 
            stdin.readLineSync()!;
            var foundReturnBook = library.searchByTitle(returnTitle);
            if (foundReturnBook.isEmpty) {
            print("No book found with that title.");
            } else {
            foundReturnBook[0].returnBook();
            print("You have returned '{foundReturnBook[].title}'.");
            }
            break;

            case "5":
            // Exit the program
            print("Exiting... ");
            return;
            default:
            print("Invalid choice. please try again.");

    }

  }
}