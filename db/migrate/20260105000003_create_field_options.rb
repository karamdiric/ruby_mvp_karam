class CreateFieldOptions < ActiveRecord::Migration[8.1]
  def change
    create_table :field_options do |t|
      t.references :field, null: false, foreign_key: true
      t.string :label, null: false
      t.string :value, null: false
      t.integer :position, default: 0

      t.timestamps
    end

    add_index :field_options, [ :field_id, :position ]
  end
end
