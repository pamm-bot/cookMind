require "test_helper"

class ProfilTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "chef@example.com", password: "password123")
  end

  test "belongs to a user" do
    assert_not Profil.new.valid?
    assert Profil.new(user: @user).valid?
  end

  test "keeps the ingredients list and dietary preferences" do
    profil = Profil.create!(
      user: @user,
      ingredients: [ "eggs", "flour", "milk" ],
      dietary_preferences: "vegetarian, no nuts"
    )

    assert_equal [ "eggs", "flour", "milk" ], profil.reload.ingredients
    assert_equal "vegetarian, no nuts", profil.dietary_preferences
  end
end
