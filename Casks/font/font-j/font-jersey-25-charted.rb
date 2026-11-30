cask "font-jersey-25-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jersey25charted/Jersey25Charted-Regular.ttf"
  name "Jersey 25 Charted"
  desc "Block letters on a 25-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Jersey+25+Charted"

  font "Jersey25Charted-Regular.ttf"

  zap :not_required
end
