class Player < ApplicationRecord
  belongs_to :user, optional: true

  has_many :matches_won, class_name: "Match", foreign_key: "winner_id", dependent: :destroy
  has_many :matches_lost, class_name: "Match", foreign_key: "loser_id", dependent: :destroy

  validates :name, presence: true

  scope :by_name, -> { order(:name) }

  def wins_count
    matches_won.size
  end

  def losses_count
    matches_lost.size
  end

  def self.ranked_leaderboard(relation = all)
    relation.map { |p| { player: p, wins: p.wins_count, losses: p.losses_count } }.sort_by { |e| -e[:wins] }
  end
end
