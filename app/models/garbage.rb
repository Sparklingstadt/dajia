class Garbage < ApplicationRecord
  has_many :off_dates

  validates :kind, presence: true
  validates :week, absence: true, if: :is_every_week?
  validates :week, inclusion: { in: 1..5 }, unless: :is_every_week?
  validates :day, inclusion: { in: 1..7 }
end
