class LeaderboardController < LeagueController
  def index
    @leaderboard = Player.ranked_leaderboard(
      current_user.players.includes(:matches_won, :matches_lost)
    )
  end
end
