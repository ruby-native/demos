User.where.not(email_address: "joe@masilotti.com").destroy_all

user = User.find_or_create_by!(email_address: "joe@masilotti.com") do |u|
  u.name = "Joe Masilotti"
  u.password = "password123"
  u.password_confirmation = "password123"
end
user.update!(name: "Joe Masilotti") if user.name.blank?

user.todos.destroy_all

today = Date.current

next_round_hour = [ Time.current.change(min: 0, sec: 0) + 1.hour, today.end_of_day - 2.hours ].min
buy_milk_due    = [ today.beginning_of_day + 18.hours, next_round_hour ].max
dentist_due     = [ today.beginning_of_day + 20.hours, buy_milk_due + 2.hours ].max

[
  { title: "Buy milk",         due_at: buy_milk_due },
  { title: "Schedule dentist", due_at: dentist_due }
].each { |attrs| user.todos.create!(attrs) }

# Extra Inbox rows the UI suites mutate (completed, signed out on), plus the
# second account they switch to without ever signing out. Seeded only for
# test-support servers (bin/ci), so dev and screenshot databases keep the
# curated two-row Inbox below and only ever hold one user.
if ENV["RUBY_NATIVE_TEST_SUPPORT"]
  [
    { title: "Back up the laptop",  description: "Photos and the Documents folder." },
    { title: "Reply to the landlord" }
  ].each { |attrs| user.todos.create!(attrs) }

  other = User.create!(
    email_address: "second@example.com",
    name: "Second Account",
    password: "password123",
    password_confirmation: "password123"
  )
  other.todos.create!(title: "Second account todo")
end

[
  { title: "Renew passport",           due_at: today + 5.days },
  { title: "Cancel old gym membership" },
  { title: "Plan weekend trip",        description: "Look into Bend or the coast." }
].each { |attrs| user.todos.create!(attrs) }

[
  { title: "Sign birthday card",       completed_at: 2.days.ago },
  { title: "Take out recycling",       completed_at: 3.days.ago }
].each { |attrs| user.todos.create!(attrs) }

puts "Seeded user joe@masilotti.com (password: password123) with #{user.todos.count} todos"
