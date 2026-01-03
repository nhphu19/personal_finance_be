class CreateBudgets < ::ActiveRecord::Migration[7.0]
  def change
    create_table(:budgets) do |t|
      t.references(:user, null: false, foreign_key: true)
      t.references(:category, null: false, foreign_key: true)
      t.decimal(:amount, null: false, precision: 10, scale: 2)
      t.date(:period_start, null: false)
      t.date(:period_end, null: false)
      t.integer(:period_type, null: false, default: 1)

      t.timestamps
    end

    add_index(:budgets, %i[user_id category_id period_start period_end], name: 'index_budgets_on_user_category_period')
  end
end
