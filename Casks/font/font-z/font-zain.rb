cask "font-zain" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/zain"
  name "Zain"
  desc "Sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Zain"

  font "Zain-Black.ttf"
  font "Zain-Bold.ttf"
  font "Zain-ExtraBold.ttf"
  font "Zain-ExtraLight.ttf"
  font "Zain-Italic.ttf"
  font "Zain-Light.ttf"
  font "Zain-LightItalic.ttf"
  font "Zain-Regular.ttf"

  zap :not_required
end
