class PlayersController < ApplicationController
  def index
    @players = Player.all
  end

  def new
    @player = Player.new
  end

  def edit
    @player = Player.find(params[:id])
  end

  def create
    @players = Player.new(player_params)
    if @players.save
      redirect_to players_path
    else
      render :new, status: :unprocessing_entity
    end
  end

  def show
  end

  def update
    @players = Player.find(params[:id])
    if @players.update(player_params)
      redirect_to players
    else
      render :edit, status: :unprocessing_entity
    end
  end

  def destroy
    @player = Player.find(params[:id])
    @player.destroy
    redirect_to players_path, notice: "Player deleted"
  end

  def leaderboard
    # for calculating the losses i go with scenario of both opponent_id not match with player id and also the winner 
    # id is not with the player id then it is conssider as losses 
    @result = ActiveRecord::Base.connection.execute("select 
    p.name,count(case when m.winner_id = p.id then 1 end) as wins,count(case 
      when (m.opponent1_id = p.id or m.opponent2_id = p.id)
      and m.winner_id != p.id then 1 
    end) as losses from players p left join matches m on p.id = m.opponent1_id or p.id = m.opponent2_id group by p.name
    order by wins desc;")
    @highest_wins = @result.first
  end

  private
  def player_params
     params.expect(player: [ :name ])
  end
end
