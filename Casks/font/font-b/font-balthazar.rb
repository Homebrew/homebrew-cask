cask "font-balthazar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/balthazar/Balthazar-Regular.ttf"
  name "Balthazar"
  desc "Serif typeface by Dario Manuel Muhafara"
  homepage "https://fonts.google.com/specimen/Balthazar"

  font "Balthazar-Regular.ttf"

  zap :not_required
end
