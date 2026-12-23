cask "font-slackside-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/slacksideone/SlacksideOne-Regular.ttf"
  name "Slackside One"
  desc "Handwritten typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Slackside+One"

  font "SlacksideOne-Regular.ttf"

  zap :not_required
end
