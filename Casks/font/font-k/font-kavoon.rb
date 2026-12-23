cask "font-kavoon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kavoon/Kavoon-Regular.ttf"
  name "Kavoon"
  desc "Upright script display typeface by Viktoriya Grabowska"
  homepage "https://fonts.google.com/specimen/Kavoon"

  font "Kavoon-Regular.ttf"

  zap :not_required
end
