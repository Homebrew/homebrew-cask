cask "font-jersey-10" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jersey10/Jersey10-Regular.ttf"
  name "Jersey 10"
  desc "Block letters on a 10-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Jersey+10"

  font "Jersey10-Regular.ttf"

  zap :not_required
end
