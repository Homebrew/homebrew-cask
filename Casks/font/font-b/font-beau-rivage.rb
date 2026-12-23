cask "font-beau-rivage" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/beaurivage/BeauRivage-Regular.ttf"
  name "Beau Rivage"
  desc "High-contrast calligraphic script with ornamental capitals"
  homepage "https://fonts.google.com/specimen/Beau+Rivage"

  font "BeauRivage-Regular.ttf"

  zap :not_required
end
