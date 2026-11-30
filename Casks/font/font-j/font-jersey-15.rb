cask "font-jersey-15" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jersey15/Jersey15-Regular.ttf"
  name "Jersey 15"
  desc "Block letters on a 15-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Jersey+15"

  font "Jersey15-Regular.ttf"

  zap :not_required
end
