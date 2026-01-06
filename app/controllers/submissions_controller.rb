class SubmissionsController < ApplicationController
  before_action :set_form
  before_action :set_submission, only: [:show]
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  def index
    @submissions = @form.submissions.includes(:responses).order(created_at: :desc)
  end

  def show
    @responses_by_field = @submission.responses.group_by(&:field_id)
  end

  private

  def set_form
    @form = Form.includes(fields: :field_options).find(params[:form_id])
  end

  def set_submission
    @submission = @form.submissions.find(params[:id])
  end

  def record_not_found
    redirect_to forms_path, alert: "Submission not found."
  end
end
