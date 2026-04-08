class MatchesController < ApplicationController
  def index
    @matches = Match.all 
  end

  def new
    @match = Match.new
  end

  def create
    @match = Match.new(match_params)

    if same_players?
      flash[:error] = "Post could not be created"
      redirect_to new_match_path
      return
    else
      if params[:match][:winner_id] == "p1"
      @match.winner_id = @match.opponent1_id
      elsif params[:match][:winner_id] == "p2"
        @match.winner_id = @match.opponent2_id
      end

      if @match.save
        redirect_to matches_path, notice: "Match created"
      else
        render :new, status: :unprocessable_entity
      end
    end
  end

  def edit
    @match = Match.find(params[:id])
  end 

  def update
    @match = Match.find(params[:id])

    if @match.update(match_params)
      redirect_to matches_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def show
    @match = Match.find(params[:id]) 
  end 

  def destroy
    @match = Match.find(params[:id])   
    @match.destroy
    redirect_to matches_path
  end

  private
  
  def match_params
    params.require(:match).permit(:opponent1_id, :opponent2_id, :winner_id)
  end

  def same_players?
    params[:match][:opponent1_id].to_s == params[:match][:opponent2_id].to_s
  end
end