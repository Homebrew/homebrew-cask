cask "font-jersey-20" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jersey20/Jersey20-Regular.ttf"
  name "Jersey 20"
  desc "Block letters on a 20-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Jersey+20"

  font "Jersey20-Regular.ttf"

  zap :not_required
end
