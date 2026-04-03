class ApplicationController < ActionController::API
  private

  def user_response(user)
    {
      id: user.id,
      email: user.email,
      username: user.username
    }
  end

  def book_response(book)
    {
      id: book.id,
      title: book.title,
      author: book.author,
      isbn: book.isbn,
      pages: book.pages
    }
  end

  def user_book_response(user_book)
    {
      id: user_book.id,
      status: user_book.status,
      started_reading_at: user_book.started_reading_at,
      finished_reading_at: user_book.finished_reading_at,
      book: book_response(user_book.book)
    }
  end

  def loan_response(loan)
    {
      id: loan.id,
      status: loan.status,
      loaned_at: loan.loaned_at,
      expected_return_date: loan.expected_return_date,
      returned_at: loan.returned_at,
      lender: user_response(loan.lender),
      borrower: user_response(loan.borrower),
      user_book: user_book_response(loan.user_book)
    }
  end
end
