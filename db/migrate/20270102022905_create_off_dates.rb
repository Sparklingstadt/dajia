class CreateOffDates < ActiveRecord::Migration[8.1]
  def change
    create_table :off_dates do |t|
      t.references :garbage, null: false, foreign_key: true
      t.date :off_date

      t.timestamps
    end
  end
end
