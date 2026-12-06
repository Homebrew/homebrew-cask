cask "font-saira-extra-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sairaextracondensed"
  name "Saira Extra Condensed"
  desc "Extra-condensed squarish sans serif typeface by Omnibus-Type"
  homepage "https://fonts.google.com/specimen/Saira+Extra+Condensed"

  font "SairaExtraCondensed-Black.ttf"
  font "SairaExtraCondensed-Bold.ttf"
  font "SairaExtraCondensed-ExtraBold.ttf"
  font "SairaExtraCondensed-ExtraLight.ttf"
  font "SairaExtraCondensed-Light.ttf"
  font "SairaExtraCondensed-Medium.ttf"
  font "SairaExtraCondensed-Regular.ttf"
  font "SairaExtraCondensed-SemiBold.ttf"
  font "SairaExtraCondensed-Thin.ttf"

  zap :not_required
end
