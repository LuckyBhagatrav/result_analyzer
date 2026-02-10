require "rails_helper"

RSpec.describe "Results API", type: :request do
  it "creates a test result from MSM payload" do
    post "/api/v1/results", params: {
      result: {
        student_name: "Lucky",
        subject: "Math",
        marks: 88,
        timestamp: "2026-02-10T10:15:00+05:30"
      }
    }

    expect(response).to have_http_status(:created)
    expect(TestResult.count).to eq(1)
  end

  it "returns errors for invalid payload" do
    post "/api/v1/results", params: { result: { subject: "Math" } }
    expect(response).to have_http_status(:unprocessable_entity)
    expect(JSON.parse(response.body)["errors"]).to be_present
  end
end
