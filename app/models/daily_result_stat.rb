class DailyResultStat < ApplicationRecord
  validates :date, :subject, presence: true
  validates :daily_low, :daily_high, :result_count, presence: true
end
