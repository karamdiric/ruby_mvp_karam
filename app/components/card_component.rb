# frozen_string_literal: true

require "tailwind_merge"

class CardComponent < ViewComponent::Base
  renders_one :header
  renders_one :body
  renders_one :footer

  def initialize(hoverable: false, **options)
    @hoverable = hoverable
    @options = options
  end

  def call
    custom_classes = @options.delete(:class)
    final_classes = TailwindMerge::Merger.new.merge([class_names, custom_classes])

    content_tag(:div, class: final_classes, **@options) do
      content
    end
  end

  private

  def class_names
    classes = "block p-6 bg-white border border-gray-200 rounded-lg shadow"
    classes += " hover:bg-gray-50" if @hoverable
    classes
  end
end
