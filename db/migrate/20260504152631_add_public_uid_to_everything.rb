class AddPublicUidToEverything < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :public_uid, :string
    add_index  :users, :public_uid, unique: true

    add_column :products, :public_uid, :string
    add_index  :products, :public_uid, unique: true

    add_column :line_items, :public_uid, :string
    add_index  :line_items, :public_uid, unique: true

    add_column :orders, :public_uid, :string
    add_index  :orders, :public_uid, unique: true
  end
end
