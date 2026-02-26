class MatchesController < LeagueController
  before_action :set_match, only: [ :show, :edit, :update, :destroy ]
  before_action :set_players, only: [ :new, :create, :edit, :update ]

  def index
    @matches = current_user.matches.includes(:winner, :loser).recent
  end

  def show
  end

  def new
    @match = current_user.matches.build
  end

  def create
    @match = current_user.matches.build(match_params)
    if @match.save
      redirect_to matches_path, notice: flash_message(:match, :created)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @match.update(match_params)
      redirect_to match_path(@match), notice: flash_message(:match, :updated)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @match.destroy
    redirect_to matches_path, notice: flash_message(:match, :destroyed)
  end

  private

  def set_match
    @match = current_user.matches.includes(:winner, :loser).find(params[:id])
  end

  def set_players
    @players = current_user.players.by_name
  end

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end
