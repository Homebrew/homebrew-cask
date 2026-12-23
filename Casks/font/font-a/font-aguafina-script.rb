cask "font-aguafina-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/aguafinascript/AguafinaScript-Regular.ttf"
  name "Aguafina Script"
  desc "Formal script typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Aguafina+Script"

  font "AguafinaScript-Regular.ttf"

  zap :not_required
end
