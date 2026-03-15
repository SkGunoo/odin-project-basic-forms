class PagesController < ApplicationController
  def select_user
    user_id = params[:id]
    redirect_to edit_user_path(user_id)
  end
end
