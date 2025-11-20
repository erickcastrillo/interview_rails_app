require "application_system_test_case"

class UsersTest < ApplicationSystemTestCase
  setup do
    @user = users(:one)
  end

  test "visiting the index" do
    visit users_url
    assert_selector "h1", text: "Users"
  end

  test "creating a User" do
    visit users_url
    find(:link, 'New user').click

    fill_in "Name", with: "Test User"
    check "Is cool"
    select "A Hunch", from: "Reason for cool"
    click_on "Create User"

    assert_text "Name: Test User"
    assert_text "Is cool: true"
    assert_text "Reason for cool: A Hunch"
    assert_text "User was successfully created"
    click_on "Back to users"
  end

  test "updating a User" do
    visit users_url
    click_on "Edit", match: :first

    fill_in "Name", with: @user.name
    check "Is cool" if @user.is_cool
    click_on "Update User"

    assert_text "Name: #{@user.name}"
    assert_text "Is cool: #{@user.is_cool}"
    assert_text "User was successfully updated"
    click_on "Back to users"
  end

  test "destroying a User" do
    visit users_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_selector "h1", text: "Users"

  end

  test "should toggle reason for cool field based on is_cool checkbox" do
    visit new_user_url

    reason_for_cool_field = find_field("Reason for cool", visible: :all)
    is_cool_checkbox = find_field("user_is_cool")

    # Initially, the reason for cool field should be hidden if is_cool is unchecked
    assert_not reason_for_cool_field.visible?

    # Check "Is cool", and reason for cool field should become visible
    is_cool_checkbox.check
    assert reason_for_cool_field.visible?

    # Uncheck "Is cool", and reason for cool field should become hidden again
    is_cool_checkbox.uncheck
    assert_not reason_for_cool_field.visible?
  end
end
