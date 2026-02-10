class MonthlyAverageResult < ApplicationRecord
  validates :run_date, :subject, :start_date, :end_date, presence: true
  validates :avg_daily_low, :avg_daily_high, :result_count, presence: true
end
