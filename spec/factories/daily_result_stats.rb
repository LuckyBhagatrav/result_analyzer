FactoryBot.define do
  factory :daily_result_stat do
    date { Date.parse("2026-02-09") }
    subject { "Math" }
    daily_low { 20 }
    daily_high { 90 }
    result_count { 50 }
  end
end
