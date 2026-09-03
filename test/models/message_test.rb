require "test_helper"

class MessageTest < ActiveSupport::TestCase
  setup do
    user = User.create!(email: "chef@example.com", password: "password123")
    @chat = Chat.create!(user: user)
  end

  test "belongs to a chat" do
    assert_not Message.new(role: "user", content: "Hi").valid?
    assert Message.new(chat: @chat, role: "user", content: "Hi").valid?
  end

  test "allows up to MAX_USER_MESSAGES user messages per chat" do
    Message::MAX_USER_MESSAGES.times do |i|
      assert @chat.messages.create(role: "user", content: "message #{i}").persisted?
    end

    one_too_many = @chat.messages.create(role: "user", content: "over the limit")
    assert_not one_too_many.persisted?
    assert_match(/#{Message::MAX_USER_MESSAGES} messages/, one_too_many.errors[:content].join)
  end

  test "assistant replies do not count toward the user message limit" do
    Message::MAX_USER_MESSAGES.times { |i| @chat.messages.create!(role: "user", content: "q#{i}") }

    assert @chat.messages.create(role: "assistant", content: "Here is a recipe").persisted?
  end
end
