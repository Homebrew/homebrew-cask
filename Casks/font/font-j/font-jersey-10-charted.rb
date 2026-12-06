cask "font-jersey-10-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jersey10charted/Jersey10Charted-Regular.ttf"
  name "Jersey 10 Charted"
  desc "Block letters on a 10-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Jersey+10+Charted"

  font "Jersey10Charted-Regular.ttf"

  zap :not_required
end
