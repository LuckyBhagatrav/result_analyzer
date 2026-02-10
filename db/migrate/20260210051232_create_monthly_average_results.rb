class CreateMonthlyAverageResults < ActiveRecord::Migration[7.0]
  def change
    create_table :monthly_average_results do |t|
      t.date :run_date
      t.string :subject
      t.decimal :avg_daily_low
      t.decimal :avg_daily_high
      t.integer :result_count
      t.date :start_date
      t.date :end_date

      t.timestamps
    end
    add_index :monthly_average_results, [:run_date, :subject], unique: true
  end
end
