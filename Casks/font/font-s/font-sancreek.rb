cask "font-sancreek" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sancreek/Sancreek-Regular.ttf"
  name "Sancreek"
  desc "Tuscan display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Sancreek"

  font "Sancreek-Regular.ttf"

  zap :not_required
end
