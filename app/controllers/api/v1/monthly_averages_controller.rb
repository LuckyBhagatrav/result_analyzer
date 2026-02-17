class Api::V1::MonthlyAveragesController < ApplicationController
  def index
    run_date = params[:run_date].present? ? Date.parse(params[:run_date]) : Time.zone.today
    rows = MonthlyAverageResult.where(run_date: run_date).order(:subject)
    render json: rows.as_json(only: [:run_date, :subject, :avg_daily_low, :avg_daily_high, :result_count, :start_date, :end_date])
  end
end

