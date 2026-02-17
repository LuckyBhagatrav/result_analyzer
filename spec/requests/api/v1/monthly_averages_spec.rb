require "rails_helper"

RSpec.describe "MonthlyAverages API", type: :request do
  it "returns monthly averages for given run_date" do
    run_date = Date.parse("2026-02-16")
    MonthlyAverageResult.create!(run_date: run_date,subject: "Math",avg_daily_low: 40.0,avg_daily_high: 70.0, result_count: 210, start_date: Date.parse("2026-02-09"),end_date: Date.parse("2026-02-15"))
    MonthlyAverageResult.create!(run_date: run_date,subject: "Science",avg_daily_low: 35.0,avg_daily_high: 65.0,result_count: 205,start_date: Date.parse("2026-02-09"),end_date: Date.parse("2026-02-15"))
    MonthlyAverageResult.create!(run_date: run_date - 1.month,subject: "Math",avg_daily_low: 10.0,avg_daily_high: 20.0,result_count: 200,start_date: Date.parse("2026-01-01"),end_date: Date.parse("2026-01-07"))
    get "/api/v1/monthly_averages", params: { run_date: "2026-02-16" }
    expect(response).to have_http_status(:ok)
    body = JSON.parse(response.body)
    expect(body.size).to eq(2)
    subjects = body.map { |r| r["subject"] }
    expect(subjects).to match_array(["Math", "Science"])
    math = body.find { |r| r["subject"] == "Math" }
    expect(math["avg_daily_low"].to_f).to eq(40.0)
    expect(math["avg_daily_high"].to_f).to eq(70.0)
    expect(math["result_count"]).to eq(210)
  end

  it "defaults to today's run_date if no param" do
    today = Time.zone.today
    MonthlyAverageResult.create!(run_date: today, subject: "Math", avg_daily_low: 40.0, avg_daily_high: 70.0,result_count: 210, start_date: today - 7.days, end_date: today - 1.day)
    get "/api/v1/monthly_averages"
    expect(response).to have_http_status(:ok)
    body = JSON.parse(response.body)
    expect(body.size).to eq(1)
    expect(body.first["run_date"]).to eq(today.to_s)
  end
end
