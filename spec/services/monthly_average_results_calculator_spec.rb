require "rails_helper"

RSpec.describe MonthlyAverageResultsCalculator do
  it "extends range until total results reach 200" do
    run_date = Date.parse("2026-02-10")
    subject = "Math"
    create(:daily_result_stat, subject: subject, date: run_date - 1.day, daily_low: 10, daily_high: 90, result_count: 30)
    create(:daily_result_stat, subject: subject, date: run_date - 2.days, daily_low: 20, daily_high: 80, result_count: 30)
    create(:daily_result_stat, subject: subject, date: run_date - 3.days, daily_low: 30, daily_high: 70, result_count: 30)
    create(:daily_result_stat, subject: subject, date: run_date - 4.days, daily_low: 40, daily_high: 60, result_count: 30)
    create(:daily_result_stat, subject: subject, date: run_date - 5.days, daily_low: 50, daily_high: 50, result_count: 30)
    create(:daily_result_stat, subject: subject, date: run_date - 6.days, daily_low: 60, daily_high: 40, result_count: 30)
    create(:daily_result_stat, subject: subject, date: run_date - 7.days, daily_low: 70, daily_high: 30, result_count: 30)
    described_class.call(run_date: run_date)
    avg = MonthlyAverageResult.find_by(run_date: run_date, subject: subject)
    expect(avg).to be_present
    expect(avg.result_count).to be >= 200
    expect(avg.avg_daily_low.to_f).to eq(40.0)
  end
end
