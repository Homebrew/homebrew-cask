cask "font-patrick-hand" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/patrickhand/PatrickHand-Regular.ttf"
  name "Patrick Hand"
  desc "Upright script typeface by Patrick Wagesreiter"
  homepage "https://fonts.google.com/specimen/Patrick+Hand"

  font "PatrickHand-Regular.ttf"

  zap :not_required
end
