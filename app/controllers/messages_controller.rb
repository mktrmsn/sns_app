class MessagesController < ApplicationController
    before_action :authenticate_user!
    def create
        @user = User.find(params[:receiver_id])
        Message.create(sender_id: current_user.id, receiver_id: @user.id, content: params[:content])
        redirect_to user_path(@user)
    end
    def destroy
        message = Message.find_by(id: params[:id], sender_id: current_user.id) || Message.find_by(id: params[:id], receiver_id: current_user.id)
        message.destroy
        redirect_to messages_path
    end
    def index
        @messages = Message.where(sender_id: current_user.id).or(Message.where(receiver_id: current_user.id)).order(created_at: :desc)
    end
    def show
        @user = User.find(params[:id])
        @messages = Message.where(sender_id: current_user.id, receiver_id: @user.id).or(Message.where(sender_id: @user.id, receiver_id: current_user.id)).order(created_at: :desc)
    end
end