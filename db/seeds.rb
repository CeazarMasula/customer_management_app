require "faker"

puts "Seeding customers..."

10.times do
  Customer.create!(
    first_name: Faker::Name.first_name,
    last_name:  Faker::Name.last_name,
    dob:        Faker::Date.birthday(min_age: 18, max_age: 80),
    phone:      Faker::PhoneNumber.cell_phone_in_e164
  )
end

puts "Created #{Customer.count} customers."
