class Customer < ApplicationRecord
  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :dob, presence: true
  validates :phone, presence: true, 
    format: { with: /\A[0-9+\-()\s]+\z/, message: "should be valid" }

  validate :dob_cannot_be_in_the_future

  private

  def dob_cannot_be_in_the_future
    return if dob.blank? 
    errors.add(:dob, "should be valid and not in the future") if dob > Date.today
  end
end
