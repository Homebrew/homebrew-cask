cask "font-hind-vadodara" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/hindvadodara"
  name "Hind Vadodara"
  desc "Humanist sans serif typeface for Gujarati and Latin"
  homepage "https://fonts.google.com/specimen/Hind+Vadodara"

  font "HindVadodara-Bold.ttf"
  font "HindVadodara-Light.ttf"
  font "HindVadodara-Medium.ttf"
  font "HindVadodara-Regular.ttf"
  font "HindVadodara-SemiBold.ttf"

  zap :not_required
end
