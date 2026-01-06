class CreateResponses < ActiveRecord::Migration[8.1]
  def change
    create_table :responses do |t|
      t.references :submission, null: false, foreign_key: true
      t.references :field, null: false, foreign_key: true
      t.text :value

      t.timestamps
    end

    add_index :responses, [ :submission_id, :field_id ]
  end
end
