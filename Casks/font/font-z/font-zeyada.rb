cask "font-zeyada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/zeyada/Zeyada.ttf"
  name "Zeyada"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Zeyada"

  font "Zeyada.ttf"

  zap :not_required
end
