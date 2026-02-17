require "rails_helper"

RSpec.describe EodCalculationJob, type: :job do
  it "runs daily calculator and conditionally monthly calculator" do
    date = Date.parse("2026-02-10")
    expect(DailyResultStatsCalculator).to receive(:call).with(date: date)
    expect(MonthlySchedule).to receive(:monthly_calc_day?).with(date).and_return(true)
    expect(MonthlyAverageResultsCalculator).to receive(:call).with(run_date: date)
    described_class.new.perform(date)
  end
end
