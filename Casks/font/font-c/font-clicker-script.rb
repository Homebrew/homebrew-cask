cask "font-clicker-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/clickerscript/ClickerScript-Regular.ttf"
  name "Clicker Script"
  desc "Informal script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Clicker+Script"

  font "ClickerScript-Regular.ttf"

  zap :not_required
end
