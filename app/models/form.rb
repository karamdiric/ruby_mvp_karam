class Form < ApplicationRecord
  has_many :fields, -> { order(position: :asc) }, dependent: :destroy
  has_many :submissions, dependent: :destroy

  validates :title, presence: true
  validate :must_have_at_least_one_field

  accepts_nested_attributes_for :fields, allow_destroy: true, reject_if: :all_blank

  before_save :set_field_positions

  private

  def must_have_at_least_one_field
    if fields.reject(&:marked_for_destruction?).empty?
      errors.add(:base, "Form must have at least one field")
    end
  end

  def set_field_positions
    fields.each_with_index do |field, index|
      field.position = index
    end
  end
end
