require "test_helper"

class CustomerTest < ActiveSupport::TestCase
  test "should not save without required fields" do
    customer = Customer.new
    assert_not customer.save, "Saved the customer without required fields"
  end

  test "should save with valid attributes" do
    customer = Customer.new(first_name: "John", last_name: "Doe", dob: "1990-01-01", phone: "09171234567")
    assert customer.save, "Failed to save valid customer"
  end
end
