FactoryBot.define do
  factory :test_result do
    student_name {"student a"}
    subject {"math"}
    marks {75}
    generated_at {Time.current}
  end
end
