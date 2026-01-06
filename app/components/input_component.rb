# frozen_string_literal: true

class InputComponent < ViewComponent::Base
  def initialize(form:, field:, label: nil, field_type: :text, options: {}, wrapper: true, **html_options)
    @form = form
    @field = field
    @label = label
    @field_type = field_type
    @options = options
    @wrapper = wrapper
    @html_options = html_options
  end

  def call
    if @wrapper
      content_tag(:div, class: "mb-6") do
        concat(label_tag) if @label
        concat(input_tag)
      end
    else
      safe_join([
        (@label ? label_tag : nil),
        input_tag
      ].compact)
    end
  end

  private

  def label_tag
    @form.label(@field, @label, class: "block mb-2 text-sm font-medium text-gray-900")
  end

  def input_tag
    opts = @html_options.except(:class, :data).merge(class: input_classes)
    opts[:data] = @html_options[:data] if @html_options[:data]

    case @field_type
    when :select
      @form.select(@field, @options, {}, opts)
    when :number
      @form.number_field(@field, opts)
    else
      @form.text_field(@field, opts)
    end
  end

  def input_classes
    "border border-gray-300 bg-white text-gray-900 text-sm rounded focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5"
  end
end
