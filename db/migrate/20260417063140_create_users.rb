class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.references :account, null: false, foreign_key: true, index: true
      t.string :email
      t.string :password_digest
      t.string :name
      t.string :role
      t.timestamps
    end
  end
end
