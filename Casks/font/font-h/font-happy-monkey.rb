cask "font-happy-monkey" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/happymonkey/HappyMonkey-Regular.ttf"
  name "Happy Monkey"
  desc "Brush script display typeface by Brenda Gallo"
  homepage "https://fonts.google.com/specimen/Happy+Monkey"

  font "HappyMonkey-Regular.ttf"

  zap :not_required
end
