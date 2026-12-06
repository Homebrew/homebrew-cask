cask "font-cute-font" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cutefont/CuteFont-Regular.ttf"
  name "Cute Font"
  desc "Display typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Cute+Font"

  font "CuteFont-Regular.ttf"

  zap :not_required
end
