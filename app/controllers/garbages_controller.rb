class GarbagesController < ApplicationController
  def new
    @garbage = Garbage.new
  end

  def create
    @garbage = Garbage.new(garbage_params)
    if @garbage.save
      redirect_to garbages_path
    else
      render :new, status: :unprocessable_content
    end
  end

  def index
    @garbages = Garbage.all
  end

  private

  def garbage_params
    params.expect(garbage: [ :kind, :is_every_week, :week, :day ])
  end
end
