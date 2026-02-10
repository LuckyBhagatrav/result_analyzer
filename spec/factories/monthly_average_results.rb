FactoryBot.define do
  factory :monthly_average_result do
    run_date { "2026-02-10" }
    subject { "MyString" }
    avg_daily_low { "9.99" }
    avg_daily_high { "9.99" }
    result_count { 1 }
    start_date { "2026-02-10" }
    end_date { "2026-02-10" }
  end
end
