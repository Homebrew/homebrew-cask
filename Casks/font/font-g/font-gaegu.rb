cask "font-gaegu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gaegu"
  name "Gaegu"
  desc "Upright script typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Gaegu"

  font "Gaegu-Bold.ttf"
  font "Gaegu-Light.ttf"
  font "Gaegu-Regular.ttf"

  zap :not_required
end
