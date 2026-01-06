class Field < ApplicationRecord
  belongs_to :form
  has_many :field_options, -> { order(position: :asc) }, dependent: :destroy
  has_many :responses, dependent: :destroy

  validates :label, presence: true
  validates :field_type, presence: true, inclusion: { in: %w[text number select] }

  accepts_nested_attributes_for :field_options, allow_destroy: true, reject_if: :all_blank

  before_save :set_option_positions

  private

  def set_option_positions
    field_options.each_with_index do |option, index|
      option.position = index
    end
  end
end
