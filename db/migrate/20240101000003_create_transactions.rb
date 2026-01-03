# Migration to create transactions table
class CreateTransactions < ::ActiveRecord::Migration[7.0]
  def change
    create_table(:transactions) do |t|
      t.references(:user, null: false, foreign_key: true)
      t.references(:category, null: false, foreign_key: true)
      t.decimal(:amount, null: false, precision: 10, scale: 2)
      t.text(:description, null: false)
      t.date(:transaction_date, null: false)
      t.integer(:transaction_type, null: false, default: 0)

      t.timestamps
    end

    add_index(:transactions, :transaction_date)
    add_index(:transactions, :transaction_type)
    add_index(:transactions, %i[user_id transaction_date])
  end
end
