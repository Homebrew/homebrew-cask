cask "font-butterfly-kids" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/butterflykids/ButterflyKids-Regular.ttf"
  name "Butterfly Kids"
  desc "Informal script typeface by Tart Workshop"
  homepage "https://fonts.google.com/specimen/Butterfly+Kids"

  font "ButterflyKids-Regular.ttf"

  zap :not_required
end
