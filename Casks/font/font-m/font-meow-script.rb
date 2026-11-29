cask "font-meow-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/meowscript/MeowScript-Regular.ttf"
  name "Meow Script"
  desc "Brush script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Meow+Script"

  font "MeowScript-Regular.ttf"

  zap :not_required
end
