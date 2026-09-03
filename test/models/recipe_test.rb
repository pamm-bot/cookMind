require "test_helper"

class RecipeTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "chef@example.com", password: "password123")
  end

  test "is valid with a title, content and a user" do
    assert Recipe.new(user: @user, title: "Pasta", content: "Cook the pasta").valid?
  end

  test "requires a title" do
    assert_not Recipe.new(user: @user, content: "Cook the pasta").valid?
  end

  test "requires content" do
    assert_not Recipe.new(user: @user, title: "Pasta").valid?
  end

  test "requires a user" do
    assert_not Recipe.new(title: "Pasta", content: "Cook the pasta").valid?
  end
end
