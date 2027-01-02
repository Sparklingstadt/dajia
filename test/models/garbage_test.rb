require "test_helper"

class GarbageTest < ActiveSupport::TestCase
  test "毎週でweekが空なら保存できる" do
    g = Garbage.new(kind: "燃える", is_every_week: true, day: 2)
    assert g.valid?
  end

  test "毎週なのにweekが入っていたら、保存できない" do
    g = Garbage.new(kind: "燃える", is_every_week: true, week: 2, day: 2)
    assert_not g.valid?
  end

  test "毎週でなく、weekが2なら、保存できる" do
    g = Garbage.new(kind: "燃える", is_every_week: false, week: 2, day: 2)
    assert g.valid?
  end

  test "毎週でなく、weekが空なら、保存できない" do
    g = Garbage.new(kind: "燃える", is_every_week: false, day: 2)
    assert_not g.valid?
  end

  test "毎週でdayが5なら「毎週金曜」" do
    g = Garbage.new(kind: "燃える", is_every_week: true, day: 5)
    assert_equal "毎週金曜", g.schedule_label
  end

  test "weekが2でdayが3なら「第2水曜」" do
    g = Garbage.new(kind: "燃える", week: 2, day: 3)
    assert_equal "第2水曜", g.schedule_label
  end
end


