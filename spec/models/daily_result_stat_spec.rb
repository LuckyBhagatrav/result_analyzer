require "rails_helper"

RSpec.describe DailyResultStat, type: :model do
  it "is valid with required fields" do
    stat = DailyResultStat.new(date: Date.today, subject: "Math", daily_low: 10, daily_high: 90, result_count: 2)
    expect(stat).to be_valid
  end

  it "is invalid without date" do
    stat = DailyResultStat.new(date: nil, subject: "Math", daily_low: 10, daily_high: 90, result_count: 2)
    expect(stat).not_to be_valid
  end
end
