class CreateRestaurants < ActiveRecord::Migration[7.2]
  def change
    create_table :restaurants do |t|
      t.string :name
      t.references :city, null: false, foreign_key: true
      t.string :cuisine
      t.decimal :rating
      t.string :address

      t.timestamps
    end
  end
end
