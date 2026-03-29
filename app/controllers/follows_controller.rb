class FollowsController < ApplicationController
    before_action :authenticate_user!
    def create
        @user = User.find(params[:user_id])
        Follow.create(follower_id: current_user.id, following_id: @user.id)
        redirect_to @user
    end
    def destroy
        @user = User.find(params[:user_id])
        follow = Follow.find_by(follower_id: current_user.id, following_id: @user.id)
        follow.destroy
        redirect_to @user
    end
end