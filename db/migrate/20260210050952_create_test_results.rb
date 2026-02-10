class CreateTestResults < ActiveRecord::Migration[7.0]
  def change
    create_table :test_results do |t|
      t.string :student_name
      t.string :subject
      t.integer :marks
      t.datetime :generated_at

      t.timestamps
    end
    add_index :test_results, [:subject, :generated_at]
  end
end
