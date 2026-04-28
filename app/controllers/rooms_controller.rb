class RoomsController < ApplicationController
  before_action :authenticate_user!, only: [:index, :new, :create, :edit, :update, :destroy]

  def index
    @rooms = current_user.rooms
  end

  def new
    @room = Room.new
    @reservation = Reservation.new
  end

  def create
    @room = current_user.rooms.new(room_params)

    if @room.save
      flash[:notice] = "ルーム登録完了しました"
      redirect_to @room
    else
      render "new", status: :unprocessable_entity
    end
  end

  def show
    @room = Room.find(params[:id])
    @reservation = Reservation.new
  end

  def destroy
    @room = current_user.rooms.find(params[:id])
    @room.destroy

    flash[:notice] = "施設を削除しました"
    redirect_to rooms_path
  end

  def edit
    @room = current_user.rooms.find(params[:id])
  end

  def update
    @room = current_user.rooms.find(params[:id])

    if @room.update(room_params)
      flash[:notice] = "施設情報を更新しました"
      redirect_to @room
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def search
    @rooms = Room.all

    if params[:area].present?
      @rooms = @rooms.where("address LIKE ?", "%#{params[:area]}%")
    end

    if params[:keyword].present?
      @rooms = @rooms.where(
        "name LIKE ? OR introduction LIKE ?",
        "%#{params[:keyword]}%",
        "%#{params[:keyword]}%"
      )
    end
  end

  private

  def room_params
    params
      .require(:room)
      .permit(:name, :introduction, :price, :address, :image)
  end
end
