require "rails_helper"

RSpec.describe DailyResultStatsCalculator do
  it "creates daily stats per subject" do
    date = Date.parse("2026-02-10")

    create(:test_result, subject: "Math", marks: 10, generated_at: Time.zone.parse("2026-02-10 09:00:00"))
    create(:test_result, subject: "Math", marks: 90, generated_at: Time.zone.parse("2026-02-10 11:00:00"))
    create(:test_result, subject: "Science", marks: 40, generated_at: Time.zone.parse("2026-02-10 12:00:00"))

    described_class.call(date: date)

    math = DailyResultStat.find_by(date: date, subject: "Math")
    expect(math.daily_low).to eq(10)
    expect(math.daily_high).to eq(90)
    expect(math.result_count).to eq(2)
  end
end
