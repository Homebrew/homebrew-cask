cask "font-germania-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/germaniaone/GermaniaOne-Regular.ttf"
  name "Germania One"
  desc "Blackletter typeface by John Vargas Beltrán"
  homepage "https://fonts.google.com/specimen/Germania+One"

  font "GermaniaOne-Regular.ttf"

  zap :not_required
end
