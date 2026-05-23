Given(/^the following movies exist:$/) do |movies_table|
  Movie.delete_all

  movies_table.hashes.each do |movie|
    Movie.create!(movie)
  end
end

When(/^I check the following ratings: (.*)$/) do |ratings|
  ratings.split(/\s*,\s*/).each do |rating|
    step %{I check "ratings_#{rating}"}
  end
end

When(/^I uncheck the following ratings: (.*)$/) do |ratings|
  ratings.split(/\s*,\s*/).each do |rating|
    step %{I uncheck "ratings_#{rating}"}
  end
end

When(/^I check all ratings$/) do
  step %{I check the following ratings: #{Movie.all_ratings.join(", ")}}
end

Then(/^I should see all of the movies$/) do
  assert_equal Movie.count, page.all("table.movie-table tbody tr").count
end

Then(/^I should see "([^"]*)" before "([^"]*)"$/) do |first_movie, second_movie|
  first_position = page.body.index(first_movie)
  second_position = page.body.index(second_movie)

  assert first_position, "Expected to find #{first_movie.inspect} on the page"
  assert second_position, "Expected to find #{second_movie.inspect} on the page"
  assert first_position < second_position,
    "Expected #{first_movie.inspect} to appear before #{second_movie.inspect}"
end
