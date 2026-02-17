require "rails_helper"

RSpec.describe MonthlySchedule do
  it "detects monthly calculation day" do
    date = Date.parse("2026-02-01")
    target = described_class.monday_of_week_of_third_wednesday(date)
    expect(described_class.monthly_calc_day?(target)).to eq(true)
    expect(described_class.monthly_calc_day?(target + 1.day)).to eq(false)
  end
end
