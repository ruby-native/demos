class PagesController < ApplicationController
  def discover
  end

  READING_GOAL = 24

  # Both ranges are computed up front so the "This year" / "All time" segments
  # swap panels client-side instead of round-tripping for a near-identical page.
  def stats
    books = Current.user.books
    this_year = books.finished.where(finished_at: Time.current.beginning_of_year..)
    all_time = books.finished
    in_progress_pages = books.currently_reading.sum(:current_page).to_i

    @reading_goal = READING_GOAL
    @currently_reading_count = books.currently_reading.count
    @want_to_read_count = books.want_to_read.count
    @finished_count = { "year" => this_year.count, "all" => all_time.count }
    @pages_read = {
      "year" => this_year.sum(:pages).to_i + in_progress_pages,
      "all" => all_time.sum(:pages).to_i + in_progress_pages
    }
  end

  def profile
    @user = Current.user
  end
end
