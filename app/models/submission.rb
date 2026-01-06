class Submission < ApplicationRecord
  belongs_to :form
  has_many :responses, dependent: :destroy

  accepts_nested_attributes_for :responses

  validate :must_have_responses

  private

  def must_have_responses
    errors.add(:base, "Must provide at least one response") if responses.empty?
  end
end
