class Api::V1::DailyStatsController < ApplicationController
  def index
    date = parse_date(params[:date]) || Time.zone.today
    stats = DailyResultStat.where(date: date).order(:subject)
    render json: stats.as_json(only: [:date, :subject, :daily_low, :daily_high, :result_count])
  end

  private
  
  def parse_date(value)
    return if value.blank?
    Date.parse(value.to_s.strip)
  rescue ArgumentError
    nil
  end
end
