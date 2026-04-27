class Room < ApplicationRecord
    validates :name, presence: true
    validates :introduction, presence: true
    validates :price, presence: true
    validates :address, presence: true

    validates :price, 
              numericality: { 
                only_integer: true, 
                greater_than_or_equal_to: 1 
              }

    belongs_to :user

    has_many :reservations, dependent: :destroy

    has_one_attached :image

    after_create :default_image

    private

    def default_image
      unless image.attached?
        image.attach(
          io: File.open(
            Rails.root.join(
              "app",
              "assets",
              "images",
              "default-image.png"
            )
          ),
          filename: "default-image.png",
          content_type: "image/png"
        )
      end
    end
end
