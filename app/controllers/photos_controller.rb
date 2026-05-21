class PhotosController < ApplicationController
  before_action :require_sign_in

  def index
    @photos = Photo.includes(:likes).all.order(:id)
  end
end
