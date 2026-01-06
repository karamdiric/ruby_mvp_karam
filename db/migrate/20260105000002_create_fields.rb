class CreateFields < ActiveRecord::Migration[8.1]
  def change
    create_table :fields do |t|
      t.references :form, null: false, foreign_key: true
      t.string :field_type, null: false
      t.string :label, null: false
      t.integer :position, default: 0

      t.timestamps
    end

    add_index :fields, [ :form_id, :position ]
  end
end
