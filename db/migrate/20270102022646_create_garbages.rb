class CreateGarbages < ActiveRecord::Migration[8.1]
  def change
    create_table :garbages do |t|
      t.string :kind
      t.integer :week
      t.boolean :is_every_week
      t.integer :day

      t.timestamps
    end
  end
end
