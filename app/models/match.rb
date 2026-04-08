class Match < ApplicationRecord
  belongs_to :opponent1, class_name: "Player"
  belongs_to :opponent2, class_name: "Player"
end