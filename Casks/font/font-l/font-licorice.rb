cask "font-licorice" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/licorice/Licorice-Regular.ttf"
  name "Licorice"
  desc "Informal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Licorice"

  font "Licorice-Regular.ttf"

  zap :not_required
end
