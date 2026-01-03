# == Schema Information
#
# Table name: categories
#
#  id          :integer          not null, primary key
#  created_at  :datetime         not null
#  description :text
#  name        :string           not null
#  updated_at  :datetime         not null
#  user_id     :integer          not null
#
# Indexes
#
#  index_categories_on_user_id           (user_id)
#  index_categories_on_user_id_and_name  (user_id,name) UNIQUE
#

class Category < ApplicationRecord
  belongs_to :user

  has_many :transactions, dependent: :destroy
  has_many :budgets, dependent: :destroy

  validates :name, presence: true
  validates :name, uniqueness: { scope: :user_id, message: 'should be unique per user' }
end
