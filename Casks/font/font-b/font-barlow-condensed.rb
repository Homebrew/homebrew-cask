cask "font-barlow-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/barlowcondensed"
  name "Barlow Condensed"
  desc "Condensed rounded sans serif typeface by Jeremy Tribby"
  homepage "https://fonts.google.com/specimen/Barlow+Condensed"

  font "BarlowCondensed-Black.ttf"
  font "BarlowCondensed-BlackItalic.ttf"
  font "BarlowCondensed-Bold.ttf"
  font "BarlowCondensed-BoldItalic.ttf"
  font "BarlowCondensed-ExtraBold.ttf"
  font "BarlowCondensed-ExtraBoldItalic.ttf"
  font "BarlowCondensed-ExtraLight.ttf"
  font "BarlowCondensed-ExtraLightItalic.ttf"
  font "BarlowCondensed-Italic.ttf"
  font "BarlowCondensed-Light.ttf"
  font "BarlowCondensed-LightItalic.ttf"
  font "BarlowCondensed-Medium.ttf"
  font "BarlowCondensed-MediumItalic.ttf"
  font "BarlowCondensed-Regular.ttf"
  font "BarlowCondensed-SemiBold.ttf"
  font "BarlowCondensed-SemiBoldItalic.ttf"
  font "BarlowCondensed-Thin.ttf"
  font "BarlowCondensed-ThinItalic.ttf"

  zap :not_required
end
