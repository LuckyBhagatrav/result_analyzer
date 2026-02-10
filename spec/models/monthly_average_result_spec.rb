require "rails_helper"

RSpec.describe MonthlyAverageResult, type: :model do
  it "is valid with required fields" do
    result = MonthlyAverageResult.new(run_date: Date.today, subject: "Math", avg_daily_low: 20.5, avg_daily_high: 80.5, result_count: 210, start_date: Date.today - 7, end_date: Date.today - 1)
    expect(result).to be_valid
  end

  it "is invalid without run_date" do
    result = MonthlyAverageResult.new( run_date: nil, subject: "Math", avg_daily_low: 20.5, avg_daily_high: 80.5, result_count: 210, start_date: Date.today - 7, end_date: Date.today - 1 )
    expect(result).not_to be_valid
  end
end
