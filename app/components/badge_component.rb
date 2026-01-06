# frozen_string_literal: true

require "tailwind_merge"

class BadgeComponent < ViewComponent::Base
  def initialize(color: :blue, size: :md, **options)
    @color = color
    @size = size
    @options = options
  end

  def call
    custom_classes = @options.delete(:class)
    final_classes = TailwindMerge::Merger.new.merge([class_names, custom_classes])

    content_tag(:span, content, class: final_classes, **@options)
  end

  private

  def class_names
    "#{base_classes} #{color_classes} #{size_classes}"
  end

  def base_classes
    "font-medium inline-flex items-center rounded"
  end

  def color_classes
    case @color
    when :blue
      "bg-blue-100 text-blue-800"
    when :green
      "bg-green-100 text-green-800"
    when :red
      "bg-red-100 text-red-800"
    when :yellow
      "bg-yellow-100 text-yellow-800"
    when :purple
      "bg-purple-100 text-purple-800"
    when :indigo
      "bg-indigo-100 text-indigo-800"
    when :pink
      "bg-pink-100 text-pink-800"
    when :cyan
      "bg-cyan-100 text-cyan-800"
    when :amber
      "bg-amber-100 text-amber-800"
    when :gray
      "bg-gray-100 text-gray-800"
    else
      "bg-blue-100 text-blue-800"
    end
  end

  def size_classes
    case @size
    when :sm
      "text-xs px-2 py-0.5"
    when :md
      "text-xs px-2.5 py-0.5"
    when :lg
      "text-sm px-3 py-1"
    else
      "text-xs px-2.5 py-0.5"
    end
  end
end
