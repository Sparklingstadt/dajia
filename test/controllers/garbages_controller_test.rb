require "test_helper"

class GarbagesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get garbages_url
    assert_response :success
  end

  test "正しい内容なら登録できる" do
    assert_difference("Garbage.count", 1) do
      post garbages_url, params: { garbage: { kind: "燃える", is_every_week: false, week: 2, day: 3 } }
    end
    assert_redirected_to garbages_url
  end

  test "正しくない内容は登録できない" do
    assert_difference("Garbage.count", 0) do
      post garbages_url, params: { garbage: { kind: "燃える", is_every_week: true, week: 2, day: 3 } }
    end
    assert_response :unprocessable_content
  end
end
