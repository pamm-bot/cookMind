require "test_helper"

class UserTest < ActiveSupport::TestCase
  def build_user(**attrs)
    User.new({ email: "chef@example.com", password: "password123" }.merge(attrs))
  end

  test "is valid with an email and a password" do
    assert build_user.valid?
  end

  test "requires an email" do
    assert_not build_user(email: nil).valid?
  end

  test "requires a password of at least 6 characters" do
    assert_not build_user(password: "12345").valid?
  end

  test "destroys its profil, recipes and chats when deleted" do
    user = build_user
    user.save!
    Profil.create!(user: user)
    Recipe.create!(user: user, title: "Soup", content: "Boil water")
    Chat.create!(user: user)

    assert_difference [ "Profil.count", "Recipe.count", "Chat.count" ], -1 do
      user.destroy
    end
  end
end
