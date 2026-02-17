FactoryBot.define do
  factory :daily_result_stat do
    date { Date.current - 1.day }
    subject { %w[math science english].sample}
    daily_low { rand(0..30) }
    daily_high { rand(70..100) }
    result_count { rand(1..100) }
  end
end
