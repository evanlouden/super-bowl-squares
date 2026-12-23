require "rails_helper"

RSpec.describe "Home authentication options", type: :feature do
  it "shows Google login/signup alongside email authentication" do
    visit root_path

    expect(page).to have_link("Log in")
    expect(page).to have_link("Sign up")
    expect(page).to have_button("Continue with Google")
    expect(page).to have_selector("form[action='#{user_google_oauth2_omniauth_authorize_path}']")
  end
end
