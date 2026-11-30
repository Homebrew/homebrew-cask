cask "font-matemasie" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/matemasie/Matemasie-Regular.ttf"
  name "Matemasie"
  desc "Sans serif typeface by Adam Yeo"
  homepage "https://fonts.google.com/specimen/Matemasie"

  font "Matemasie-Regular.ttf"

  zap :not_required
end
