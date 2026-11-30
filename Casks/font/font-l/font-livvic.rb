cask "font-livvic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/livvic"
  name "Livvic"
  desc "Humanist sans serif typeface by LV= and Jacques Le Bailly"
  homepage "https://fonts.google.com/specimen/Livvic"

  font "Livvic-Black.ttf"
  font "Livvic-BlackItalic.ttf"
  font "Livvic-Bold.ttf"
  font "Livvic-BoldItalic.ttf"
  font "Livvic-ExtraLight.ttf"
  font "Livvic-ExtraLightItalic.ttf"
  font "Livvic-Italic.ttf"
  font "Livvic-Light.ttf"
  font "Livvic-LightItalic.ttf"
  font "Livvic-Medium.ttf"
  font "Livvic-MediumItalic.ttf"
  font "Livvic-Regular.ttf"
  font "Livvic-SemiBold.ttf"
  font "Livvic-SemiBoldItalic.ttf"
  font "Livvic-Thin.ttf"
  font "Livvic-ThinItalic.ttf"

  zap :not_required
end
