# == Schema Information
#
# Table name: budgets
#
#  id           :integer          not null, primary key
#  amount       :decimal(10, 2)   not null
#  category_id  :integer          not null
#  created_at   :datetime         not null
#  period_end   :date             not null
#  period_start :date             not null
#  period_type  :integer          default(1), not null
#  updated_at   :datetime         not null
#  user_id      :integer          not null
#
# Indexes
#
#  index_budgets_on_category_id           (category_id)
#  index_budgets_on_user_category_period  (user_id,category_id,period_start,period_end)
#  index_budgets_on_user_id               (user_id)
#

class Budget < ApplicationRecord
  belongs_to :user
  belongs_to :category

  enum :period_type, { weekly: 0, monthly: 1, yearly: 2 }

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :period_start, presence: true
  validates :period_end, presence: true
  validate :period_end_after_period_start

  private

  def period_end_after_period_start
    return if period_end.blank? || period_start.blank?

    return if period_end >= period_start

    errors.add(:period_end, 'must be after period start')
  end
end
