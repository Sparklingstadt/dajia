class Garbage < ApplicationRecord
  has_many :off_dates

  validates :kind, presence: true
  validates :week, absence: true, if: :is_every_week?
  validates :week, inclusion: { in: 1..5 }, unless: :is_every_week?
  validates :day, inclusion: { in: 1..7 }

  DAYS = ["月曜", "火曜", "水曜", "木曜", "金曜", "土曜", "日曜"]
  def schedule_label
    if is_every_week?
      "毎週#{DAYS[day-1]}"
    else
      "第#{week}#{DAYS[day-1]}"
    end
  end
end
