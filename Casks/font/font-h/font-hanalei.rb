cask "font-hanalei" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hanalei/Hanalei-Regular.ttf"
  name "Hanalei"
  desc "Glyphic sans serif display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Hanalei"

  font "Hanalei-Regular.ttf"

  zap :not_required
end
