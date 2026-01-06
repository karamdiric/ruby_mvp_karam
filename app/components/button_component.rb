# frozen_string_literal: true

require "tailwind_merge"

class ButtonComponent < ViewComponent::Base
  def initialize(variant: :primary, size: :md, type: :button, **options)
    @variant = variant
    @size = size
    @type = type
    @options = options
  end

  def call
    content_tag(:button, content, **html_options)
  end

  private

  def html_options
    custom_classes = @options.delete(:class)
    @options.merge(
      type: @type,
      class: TailwindMerge::Merger.new.merge([ class_names, custom_classes ])
    )
  end

  def class_names
    "#{base_classes} #{variant_classes} #{size_classes}"
  end

  def base_classes
    "font-medium rounded cursor-pointer focus:ring-4 focus:outline-none inline-flex items-center justify-center"
  end

  def variant_classes
    case @variant
    when :primary
      "text-white bg-blue-700 hover:bg-blue-800 focus:ring-blue-300"
    when :secondary
      "text-gray-900 bg-white border border-gray-300 hover:bg-gray-100 focus:ring-gray-200"
    when :success
      "text-white bg-green-700 hover:bg-green-800 focus:ring-green-300"
    when :danger
      "text-white bg-red-700 hover:bg-red-800 focus:ring-red-300"
    when :warning
      "text-white bg-yellow-700 hover:bg-yellow-800 focus:ring-yellow-300"
    when :info
      "text-white bg-cyan-700 hover:bg-cyan-800 focus:ring-cyan-300"
    when :purple
      "text-white bg-purple-700 hover:bg-purple-800 focus:ring-purple-300"
    when :indigo
      "text-white bg-indigo-700 hover:bg-indigo-800 focus:ring-indigo-300"
    when :gray
      "text-white bg-gray-600 hover:bg-gray-700 focus:ring-gray-300"
    else
      "text-white bg-blue-700 hover:bg-blue-800 focus:ring-blue-300"
    end
  end

  def size_classes
    case @size
    when :xs
      "text-xs px-3 py-1.5"
    when :sm
      "text-sm px-3 py-2"
    when :md
      "text-sm px-5 py-2.5"
    when :lg
      "text-base px-6 py-3"
    when :xl
      "text-base px-8 py-4"
    else
      "text-sm px-5 py-2.5"
    end
  end
end
