cask "font-jersey-15-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jersey15charted/Jersey15Charted-Regular.ttf"
  name "Jersey 15 Charted"
  desc "Block letters on a 15-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Jersey+15+Charted"

  font "Jersey15Charted-Regular.ttf"

  zap :not_required
end
