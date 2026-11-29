cask "font-courgette" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/courgette/Courgette-Regular.ttf"
  name "Courgette"
  desc "Informal script typeface by Karolina Lach"
  homepage "https://fonts.google.com/specimen/Courgette"

  font "Courgette-Regular.ttf"

  zap :not_required
end
