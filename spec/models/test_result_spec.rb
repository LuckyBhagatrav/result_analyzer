require "rails_helper"

RSpec.describe TestResult, type: :model do
  it "is valid with required fields" do
    record = TestResult.new(student_name: "Lucky",subject: "Math", marks: 10, generated_at: Time.zone.now)
    expect(record).to be_valid
  end

  it "is invalid without generated_at" do
    record = TestResult.new(student_name: "Lucky", subject: "Math", marks: 10, generated_at: nil)
    expect(record).not_to be_valid
  end
end
