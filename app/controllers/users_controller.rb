class UsersController < ApplicationController
  def new
    # new user object for a form
    @user = User.new
    # get all the users to list them
    @users = User.all
  end

  def create
    # when the form gets sumbmitted from new page
    # create a new user based on the parameters from the form
    # make sure to use strong parameters to filter the params
    @user = User.new(user_params)
    @users = User.all

    if @user.save
      redirect_to new_user_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # get user info
    @user = User.find(params[:id])
  end

  def update
    # get the user you trying to edit
    @user = User.find(params[:id])
    # put params through strong params
    if @user.update(user_params)
      redirect_to root_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def user_params
    params.expect(user: [ :username, :email, :password ])
  end
end
