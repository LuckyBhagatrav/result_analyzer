FactoryBot.define do
  factory :monthly_average_result do
    run_date {Date.current}
    subject {"mystring"}
    avg_daily_low {9.99}
    avg_daily_high {9.99}
    result_count {1}
    start_date {Date.current - 5.days}
    end_date {Date.current - 1.day}
  end
end
