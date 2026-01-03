# == Schema Information
#
# Table name: transactions
#
#  id               :integer          not null, primary key
#  amount           :decimal(10, 2)   not null
#  category_id      :integer          not null
#  created_at       :datetime         not null
#  description      :text             not null
#  transaction_date :date             not null
#  transaction_type :integer          default(0), not null
#  updated_at       :datetime         not null
#  user_id          :integer          not null
#
# Indexes
#
#  index_transactions_on_category_id                   (category_id)
#  index_transactions_on_transaction_date              (transaction_date)
#  index_transactions_on_transaction_type              (transaction_type)
#  index_transactions_on_user_id                       (user_id)
#  index_transactions_on_user_id_and_transaction_date  (user_id,transaction_date)
#

class Transaction < ApplicationRecord
  belongs_to :user
  belongs_to :category

  enum :transaction_type, { expense: 0, income: 1 }

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :description, presence: true
  validates :transaction_date, presence: true
  validates :transaction_type, presence: true
end
