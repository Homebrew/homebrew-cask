cask "font-sekuya" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sekuya/Sekuya-Regular.ttf"
  name "Sekuya"
  desc "Glyphic sans serif display typeface by SEKUYA"
  homepage "https://fonts.google.com/specimen/Sekuya"

  font "Sekuya-Regular.ttf"

  zap :not_required
end
