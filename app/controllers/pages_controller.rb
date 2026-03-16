class PagesController < ApplicationController
  # gets :id value from the params and redirect to
  # edit_user_path(user_id)
  def select_user
    user_id = params[:id]
    redirect_to edit_user_path(user_id)
  end
end
