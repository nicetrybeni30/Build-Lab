class PartsController < ApplicationController
  def index
    @parts = Part.all
  end

  def show
    @part = Part.find_by!(slug: params[:id])
  end
end
