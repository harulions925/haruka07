class ReservationsController < ApplicationController
    before_action :authenticate_user!
    
  def index
    @reservations = current_user.reservations
  end

  def new
    @room = Room.find(params[:reservation][:room_id])
    @reservation = current_user.reservations.new(reservation_params)

    unless @reservation.valid?
      render "rooms/show", status: :unprocessable_entity
      return
    end

    @days = (@reservation.end_day - @reservation.start_day).to_i
    @price = @room.price * @reservation.people * @days
  end

  def create
    @room = Room.find(params[:reservation][:room_id])
    @reservation = current_user.reservations.new(reservation_params)

    @price = @room.price *
             @reservation.people *
             (@reservation.end_day - @reservation.start_day).to_i
    
    if @reservation.save
      flash[:notice] = "予約を確定しました"
      redirect_to reservation_path(@reservation.id)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @reservation = Reservation.find(params[:id])
    @price = @reservation.room.price * @reservation.people * (@reservation.end_day - @reservation.start_day).to_i
  end

  def edit
    @reservation = Reservation.find(params[:id])
    @room = @reservation.room
  end

  def update
    @reservation = Reservation.find(params[:id])
    @room = @reservation.room

    if @reservation.update(reservation_params)
      flash[:notice] = "予約情報を更新しました"
      redirect_to reservation_path(@reservation)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @reservation = Reservation.find(params[:id])
    @reservation.destroy

    flash[:notice] = "予約を削除しました"
    redirect_to reservations_path
  end

  private

  def reservation_params
    params
      .require(:reservation)
      .permit(:room_id, :start_day, :end_day, :people)
  end
end