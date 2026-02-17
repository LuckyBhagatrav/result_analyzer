require "rails_helper"

RSpec.describe "DailyStats API", type: :request do
  it "returns stats for given date" do
    date = Date.parse("2026-02-10")
    DailyResultStat.create!(date: date, subject: "Math", daily_low: 10, daily_high: 90, result_count: 2)
    DailyResultStat.create!(date: date, subject: "Science", daily_low: 40, daily_high: 40, result_count: 1)
    DailyResultStat.create!(date: date - 1.day, subject: "Math", daily_low: 5, daily_high: 50, result_count: 3)
    get "/api/v1/daily_stats", params: { date: "2026-02-10" }
    expect(response).to have_http_status(:ok)
    body = JSON.parse(response.body)
    expect(body.size).to eq(2)
    subjects = body.map { |r| r["subject"] }
    expect(subjects).to match_array(["Math", "Science"])
    math = body.find { |r| r["subject"] == "Math" }
    expect(math["daily_low"]).to eq(10)
    expect(math["daily_high"]).to eq(90)
    expect(math["result_count"]).to eq(2)
  end

  it "defaults to today's date if no date param" do
    today = Time.zone.today
    DailyResultStat.create!(date: today, subject: "Math", daily_low: 10, daily_high: 90, result_count: 2)
    get "/api/v1/daily_stats"
    expect(response).to have_http_status(:ok)
    body = JSON.parse(response.body)
    expect(body.size).to eq(1)
    expect(body.first["date"]).to eq(today.to_s)
  end

  it "falls back to today's date when date param is invalid" do
    today = Time.zone.today
    DailyResultStat.create!(date: today, subject: "Math", daily_low: 10, daily_high: 90, result_count: 2)
    get "/api/v1/daily_stats", params: { date: "not-a-date" }
    expect(response).to have_http_status(:ok)
    body = JSON.parse(response.body)
    expect(body.size).to eq(1)
    expect(body.first["date"]).to eq(today.to_s)
  end
end
