cask "font-jersey-20-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jersey20charted/Jersey20Charted-Regular.ttf"
  name "Jersey 20 Charted"
  desc "Block letters on a 20-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Jersey+20+Charted"

  font "Jersey20Charted-Regular.ttf"

  zap :not_required
end
