require "test_helper"

class ChatTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "chef@example.com", password: "password123")
  end

  test "belongs to a user" do
    assert_not Chat.new.valid?
    assert Chat.new(user: @user).valid?
  end

  test "destroys its messages when deleted" do
    chat = Chat.create!(user: @user)
    chat.messages.create!(role: "user", content: "Hi")

    assert_difference "Message.count", -1 do
      chat.destroy
    end
  end
end
