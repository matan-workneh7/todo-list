class Todo < ApplicationRecord
    validates :description, presence: true
    validates :status, presence: true
    validates :title, presence: true
    validates :title, length: { minimum: 3 }
    validates :description, length: { minimum: 10 }
    validates :title, uniqueness: true
end
