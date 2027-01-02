class GarbagesController < ApplicationController
  def index
    @garbages = Garbage.all
  end
end
