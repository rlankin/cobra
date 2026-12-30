# frozen_string_literal: true

class CreateStaff < ActiveRecord::Migration[8.1]
  def change
    create_table :staff do |t|
      t.references :user, null: false, foreign_key: true
      t.references :tournament, null: false, foreign_key: true
      t.integer :role

      t.timestamps
    end
  end
end
