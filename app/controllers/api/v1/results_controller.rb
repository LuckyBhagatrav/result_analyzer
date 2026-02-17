class Api::V1::ResultsController < ApplicationController
  def create
    result = TestResult.new(
      student_name: result_params[:student_name],
      subject: result_params[:subject],
      marks: result_params[:marks],
      generated_at: parse_timestamp(result_params[:timestamp])
    )
    if result.save
      render json: { id: result.id }, status: :created
    else
      render json: { errors: result.errors.full_messages }, status: :unprocessable_entity
    end
  rescue ArgumentError => e
    render json: { errors: [e.message] }, status: :unprocessable_entity
  end

  private

  def result_params
    params.require(:result).permit(:student_name, :subject, :marks, :timestamp)
  end

  def parse_timestamp(value)
    raise ArgumentError, "timestamp is required" if value.blank?

    parsed = Time.zone.parse(value.to_s.strip)
    raise ArgumentError, "timestamp is invalid" if parsed.nil?

    parsed
  end
end
