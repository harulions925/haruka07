class TopsController < ApplicationController
    def index
        @rooms = Room.all

        if params[:keyword].present?
          @rooms = @rooms.where(
            "address LIKE ?",
            "%#{params[:keyword]}%"
          )
        end
    end
end
