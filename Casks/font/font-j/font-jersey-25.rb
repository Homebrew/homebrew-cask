cask "font-jersey-25" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jersey25/Jersey25-Regular.ttf"
  name "Jersey 25"
  desc "Block letters on a 25-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Jersey+25"

  font "Jersey25-Regular.ttf"

  zap :not_required
end
