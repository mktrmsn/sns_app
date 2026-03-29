class CommentsController < ApplicationController
    before_action :authenticate_user!
    def create
        @post = Post.find(params[:post_id])
        @post.comments.create(user: current_user, content: params[:content])
        redirect_to @post
    end

    def destroy
        @post = Post.find(params[:post_id])
        comment = @post.comments.find_by(user: current_user)
        comment.destroy
        redirect_to @post
    end
end