cask "font-caprasimo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/caprasimo/Caprasimo-Regular.ttf"
  name "Caprasimo"
  desc "Transitional serif display typeface"
  homepage "https://fonts.google.com/specimen/Caprasimo"

  font "Caprasimo-Regular.ttf"

  zap :not_required
end
