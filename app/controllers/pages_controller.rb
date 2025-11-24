class PagesController < ApplicationController
  def index
  end

  def books
    @books = [
      { title: "The Great Gatsby", author: "F. Scott Fitzgerald" },
      { title: "To Kill a Mockingbird", author: "Harper Lee" },
      { title: "1984", author: "George Orwell" }
    ]
  end
end
