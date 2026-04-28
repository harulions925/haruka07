class CreateReservations < ActiveRecord::Migration[7.2]
  def change
    create_table :reservations do |t|
      t.integer :user_id
      t.integer :room_id
      t.date :start_day
      t.date :end_day
      t.integer :people

      t.timestamps
    end
  end
end
