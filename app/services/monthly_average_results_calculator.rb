class MonthlyAverageResultsCalculator
  MIN_DAYS = 5
  MIN_RESULTS = 200

  def self.call(run_date:)
    new(run_date).call
  end

  def initialize(run_date)
    @run_date = run_date
  end

  def call
    subjects_to_process.each do |subject|
      daily_stats = fetch_required_daily_stats(subject)
      next if daily_stats.empty?
      total_results = daily_stats.sum(&:result_count)
      MonthlyAverageResult.upsert(
        {
          run_date: @run_date,
          subject: subject,
          avg_daily_low: average(daily_stats.map(&:daily_low)),
          avg_daily_high: average(daily_stats.map(&:daily_high)),
          result_count: total_results,
          start_date: daily_stats.last.date,
          end_date: daily_stats.first.date,
          created_at: Time.current,
          updated_at: Time.current
        },
        unique_by: [:run_date, :subject]
      )
    end
  end

  private

  def subjects_to_process
    DailyResultStat.distinct.pluck(:subject)
  end

  def fetch_required_daily_stats(subject)
    collected_stats = []
    day = @run_date - 1.day
    while collected_stats.size < MIN_DAYS || collected_stats.sum(&:result_count) < MIN_RESULTS
      daily_stat = DailyResultStat.find_by(date: day, subject: subject)
      collected_stats << daily_stat if daily_stat
      day -= 1.day
      break if day < (@run_date - 365.days) # guard
    end
    collected_stats.sort_by(&:date).reverse
  end

  def average(values)
    return 0.0 if values.empty?
    (values.sum.to_f / values.size).round(2)
  end
end
