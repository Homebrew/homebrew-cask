cask "font-eater" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/eater/Eater-Regular.ttf"
  name "Eater"
  desc "Display typeface by Typomondo"
  homepage "https://fonts.google.com/specimen/Eater"

  font "Eater-Regular.ttf"

  zap :not_required
end
