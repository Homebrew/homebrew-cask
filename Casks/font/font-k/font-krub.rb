cask "font-krub" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/krub"
  name "Krub"
  desc "Humanist sans serif typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Krub"

  font "Krub-Bold.ttf"
  font "Krub-BoldItalic.ttf"
  font "Krub-ExtraLight.ttf"
  font "Krub-ExtraLightItalic.ttf"
  font "Krub-Italic.ttf"
  font "Krub-Light.ttf"
  font "Krub-LightItalic.ttf"
  font "Krub-Medium.ttf"
  font "Krub-MediumItalic.ttf"
  font "Krub-Regular.ttf"
  font "Krub-SemiBold.ttf"
  font "Krub-SemiBoldItalic.ttf"

  zap :not_required
end
