class Match < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :winner, class_name: "Player"
  belongs_to :loser, class_name: "Player"

  validates :winner_id, presence: true
  validates :loser_id, presence: true
  validate :winner_and_loser_must_differ
  validate :winner_and_loser_belong_to_user, if: -> { user_id.present? }

  scope :recent, -> { order(created_at: :desc) }

  private

  def winner_and_loser_must_differ
    return if winner_id.blank? || loser_id.blank?
    errors.add(:base, I18n.t("league.validations.match_same_player")) if winner_id == loser_id
  end

  def winner_and_loser_belong_to_user
    return if winner.blank? && loser.blank?
    errors.add(:winner_id, I18n.t("league.validations.winner_must_be_your_player")) if winner.present? && winner.user_id != user_id
    errors.add(:loser_id, I18n.t("league.validations.loser_must_be_your_player")) if loser.present? && loser.user_id != user_id
  end
end
