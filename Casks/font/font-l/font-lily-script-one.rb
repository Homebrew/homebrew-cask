cask "font-lily-script-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lilyscriptone/LilyScriptOne-Regular.ttf"
  name "Lily Script One"
  desc "Informal script display typeface by Julia Petretta"
  homepage "https://fonts.google.com/specimen/Lily+Script+One"

  font "LilyScriptOne-Regular.ttf"

  zap :not_required
end
