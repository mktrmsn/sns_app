class UsersController < ApplicationController
    def show
        @user = User.find(params[:id])
        @followers_count = Follow.where(following_id: @user.id).count
        @following_count = Follow.where(follower_id: @user.id).count
        @posts = Post.where(user_id: @user.id).order(created_at: :desc)
        @likes = Like.where(user_id: @user.id).order(created_at: :desc)
    end
end