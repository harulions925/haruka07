class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :start_day, presence: true
  validates :end_day, presence: true
  validates :people, presence: true

  validates :people,
            numericality: {
              only_integer: true,
              greater_than_or_equal_to: 1
            }

  validate :start_end_check
  validate :start_day_after_today

  private

  def start_end_check
    return if start_day.blank? || end_day.blank?

    if start_day >= end_day
      errors.add(
        :end_day,
        "はチェックイン日より後の日付を選択してください"
      )
    end
  end

  def start_day_after_today
    return if start_day.blank?

    if start_day < Date.current
      errors.add(
        :start_day,
        "は今日以降のものを選択してください"
      ) 
    end
  end
end
