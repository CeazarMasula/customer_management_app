require "test_helper"

class CustomersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @customer = Customer.create!(
      first_name: Faker::Name.first_name,
      last_name:  Faker::Name.last_name,
      dob:        Faker::Date.birthday(min_age: 18, max_age: 60),
      phone:      Faker::PhoneNumber.cell_phone_in_e164
    )
  end

  test "should get index" do
    get customers_url
    assert_response :success
    assert_select "h1", "Customers"
  end

  test "should get new" do
    get new_customer_url
    assert_response :success
    assert_select "h1", "New Customer"
  end

  test "should create customer" do
    assert_difference("Customer.count", 1) do
      post customers_url, params: {
        customer: {
          first_name: Faker::Name.first_name,
          last_name:  Faker::Name.last_name,
          dob:        Faker::Date.birthday(min_age: 18, max_age: 60),
          phone:      Faker::PhoneNumber.cell_phone_in_e164
        }
      }
    end
    assert_redirected_to customer_path(Customer.last)
  end

  test "should show customer" do
    get customer_url(@customer)
    assert_response :success
    assert_select "h1", "Customer Details"
  end

  test "should get edit" do
    get edit_customer_url(@customer)
    assert_response :success
    assert_select "h1", "Edit Customer"
  end

  test "should update customer" do
    patch customer_url(@customer), params: {
      customer: { phone: "09170000000" }
    }
    assert_redirected_to customer_path(@customer)
    @customer.reload
    assert_equal "09170000000", @customer.phone
  end

  test "should destroy customer" do
    assert_difference("Customer.count", -1) do
      delete customer_url(@customer)
    end
    assert_redirected_to customers_path
  end
end
