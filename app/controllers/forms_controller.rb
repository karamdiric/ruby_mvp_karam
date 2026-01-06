class FormsController < ApplicationController
  before_action :set_form, only: [:show, :edit, :update, :destroy, :fill, :submit]
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  def index
    @forms = Form.includes(:fields, :submissions).order(created_at: :desc)
  end

  def show
  end

  def new
    @form = Form.new
  end

  def create
    @form = Form.new(form_params)

    if @form.save
      redirect_to @form, notice: "Form was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    if @form.submissions.any?
      redirect_to @form, alert: "Cannot edit form structure after submissions have been received."
    end
  end

  def update
    if @form.submissions.any?
      redirect_to @form, alert: "Cannot edit form structure after submissions have been received."
      return
    end

    if @form.update(form_params)
      redirect_to @form, notice: "Form was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @form.destroy
    redirect_to forms_url, notice: "Form was successfully deleted."
  end

  def fill
    @submission = @form.submissions.build
  end

  def submit
    @submission = @form.submissions.build

    # Build responses for each field
    params[:responses]&.each do |field_id, value|
      @submission.responses.build(
        field_id: field_id,
        value: value
      )
    end

    if @submission.save
      redirect_to form_submissions_path(@form), notice: "Form submitted successfully!"
    else
      render :fill, status: :unprocessable_entity
    end
  end

  private

  def set_form
    @form = Form.find(params[:id])
  end

  def form_params
    params.require(:form).permit(
      :title,
      fields_attributes: [
        :id,
        :field_type,
        :label,
        :position,
        :_destroy,
        field_options_attributes: [
          :id,
          :label,
          :value,
          :position,
          :_destroy
        ]
      ]
    )
  end

  def record_not_found
    redirect_to forms_path, alert: "Form not found."
  end
end
