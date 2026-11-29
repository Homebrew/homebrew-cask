cask "font-candal" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/candal/Candal.ttf"
  name "Candal"
  desc "Humanist sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Candal"

  font "Candal.ttf"

  zap :not_required
end
