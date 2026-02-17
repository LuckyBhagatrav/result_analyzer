class DailyResultStatsCalculator
  def self.call(date:)
    new(date).call
  end

  def initialize(date)
    @date = date
  end

  def call
    range = @date.beginning_of_day..@date.end_of_day
    TestResult.where(generated_at: range).group(:subject).pluck(:subject, Arel.sql("MIN(marks)"), Arel.sql("MAX(marks)"), Arel.sql("COUNT(*)")).each do |subject, low, high, count|
      DailyResultStat.upsert({date: @date, subject: subject, daily_low: low, daily_high: high, result_count: count, created_at: Time.current, updated_at: Time.current},unique_by: [:date, :subject])
    end
  end
end
