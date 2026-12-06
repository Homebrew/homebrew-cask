cask "font-vampiro-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vampiroone/VampiroOne-Regular.ttf"
  name "Vampiro One"
  desc "Informal script display typeface by Riccardo De Franceschi"
  homepage "https://fonts.google.com/specimen/Vampiro+One"

  font "VampiroOne-Regular.ttf"

  zap :not_required
end
