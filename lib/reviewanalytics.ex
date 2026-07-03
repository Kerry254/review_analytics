defmodule ReviewAnalytics do
  @moduledoc """
  simple review analytics module for an online marketplace
  """
  def get_reviews do
    [
      %{id: 1, user: "Alice", rating: 5, comment: "Amazing service!", date: ~D[2025-01-15]},
      %{id: 2, user: "Brian", rating: 3, comment: "Average experience.", date: ~D[2025-01-18]},
      %{id: 3, user: "Carol", rating: 4, comment: "Very good", date: ~D[2025-01-12]},
      %{id: 4, user: "David", rating: 2, comment: "Needs improvement", date: ~D[2025-01-10]},
      %{id: 5, user: "Eve", rating: 5, comment: "Excellent!", date: ~D[2025-01-20]},
      %{id: 6, user: "Frank", rating: 1, comment: "Terrible experience", date: ~D[2025-01-08]},
    ]
  end

  def count_reviews do
    get_reviews() |> length()
  end

  def average_rating do
    reviews= get_reviews()
    total= Enum.reduce(reviews, 0, fn review, acc -> acc + review.rating end)
    Float.round(total/length(reviews),2)
  end

  def highest_rating do
    get_reviews()
    |> Enum.map(& &1.rating)
    |> Enum.max()
  end

  def lowest_rating do
    get_reviews()
    |> Enum.map(& &1.rating)
    |> Enum.min()
  end

  def five_star_reviews do
    filter_reviews(5)
  end

  def filter_reviews(rating) do
    get_reviews()
    |> Enum.filter(&(&1.rating == rating))
  end

  def sort_by_rating(order \\ :asc) do
    get_reviews()
    |> Enum.sort_by(& &1.rating, order)
  end

  def sort_by_date(order \\ :asc) do
    get_reviews()
    |>Enum.sort_by(& &1.date, {order,Date})
  end

end
