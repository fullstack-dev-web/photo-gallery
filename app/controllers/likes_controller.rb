class LikesController < ApplicationController
  before_action :require_sign_in
  before_action :set_photo

  def create
    @like = @photo.likes.build(user: current_user)
    @like.save
    @photo.likes.reload
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to photos_path }
    end
  end

  def destroy
    @like = @photo.likes.find_by(user: current_user)
    @like&.destroy
    @photo.likes.reload
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to photos_path }
    end
  end

  private

  def set_photo
    @photo = Photo.includes(:likes).find(params[:photo_id])
  end
end
