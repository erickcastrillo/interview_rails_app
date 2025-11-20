class User < ApplicationRecord
  validates :name, presence: true
  validates :is_cool, inclusion: { in: [true, false] }
  validate :validate_reason_for_cool
  before_validation :set_is_cool_default, on: :create

  private

  def set_is_cool_default
    self.is_cool = false if self.is_cool.nil?
  end

  def validate_reason_for_cool
    errors.add(:reason_for_cool, "Come on, you need to know that!") if is_cool && reason_for_cool == "No Idea"
  end
end


