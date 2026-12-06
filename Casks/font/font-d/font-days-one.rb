cask "font-days-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/daysone/DaysOne-Regular.ttf"
  name "Days One"
  desc "Sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Days+One"

  font "DaysOne-Regular.ttf"

  zap :not_required
end
