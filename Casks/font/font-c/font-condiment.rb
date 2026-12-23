cask "font-condiment" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/condiment/Condiment-Regular.ttf"
  name "Condiment"
  desc "Informal script typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Condiment"

  font "Condiment-Regular.ttf"

  zap :not_required
end
