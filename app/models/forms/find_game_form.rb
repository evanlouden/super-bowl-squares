# frozen_string_literal: true

class Forms::FindGameForm
  include ActiveModel::Model

  attr_accessor :game_reference

  validate :valid_game_reference

  def game
    @game ||= Game.find_by(game_reference: normalized_game_reference)
  end

  def valid_game_reference
    errors.add(:game_reference, "is invalid") unless game.present?
  end

  private

  def normalized_game_reference
    game_reference.to_s.upcase.squish
  end
end
