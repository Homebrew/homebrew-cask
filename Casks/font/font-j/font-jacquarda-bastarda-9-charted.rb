cask "font-jacquarda-bastarda-9-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jacquardabastarda9charted/JacquardaBastarda9Charted-Regular.ttf"
  name "Jacquarda Bastarda 9 Charted"
  desc "Blackletter on a 9-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Jacquarda+Bastarda+9+Charted"

  font "JacquardaBastarda9Charted-Regular.ttf"

  zap :not_required
end
