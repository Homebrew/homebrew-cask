cask "font-athiti" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/athiti"
  name "Athiti"
  desc "Humanist sans serif typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Athiti"

  font "Athiti-Bold.ttf"
  font "Athiti-ExtraLight.ttf"
  font "Athiti-Light.ttf"
  font "Athiti-Medium.ttf"
  font "Athiti-Regular.ttf"
  font "Athiti-SemiBold.ttf"

  zap :not_required
end
