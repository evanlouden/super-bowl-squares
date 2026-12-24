# frozen_string_literal: true

class  LockGamesController < ApplicationController
  before_action :set_game

  def update
    @game.update!(locked: !@game.locked)
    redirect_to game_path(@game.game_reference)
  end

  private

  def set_game
    @game = current_user.games.find_by!(game_reference: params[:id])
  end
end
