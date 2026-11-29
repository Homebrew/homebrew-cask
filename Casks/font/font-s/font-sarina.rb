cask "font-sarina" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sarina/Sarina-Regular.ttf"
  name "Sarina"
  desc "Informal script display typeface by James Grieshaber"
  homepage "https://fonts.google.com/specimen/Sarina"

  font "Sarina-Regular.ttf"

  zap :not_required
end
