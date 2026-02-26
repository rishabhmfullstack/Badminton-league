class PlayersController < LeagueController
  before_action :set_player, only: [ :destroy ]

  def index
    @players = current_user.players.by_name
  end

  def new
    @player = current_user.players.build
  end

  def create
    @player = current_user.players.build(player_params)
    if @player.save
      redirect_to players_path, notice: flash_message(:player, :created)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @player.destroy
    redirect_to players_path, notice: flash_message(:player, :destroyed)
  end

  private

  def set_player
    @player = current_user.players.find(params[:id])
  end

  def player_params
    params.require(:player).permit(:name)
  end
end
