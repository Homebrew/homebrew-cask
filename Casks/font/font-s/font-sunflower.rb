cask "font-sunflower" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sunflower"
  name "Sunflower"
  desc "Sans serif typeface for Hangul and Latin"
  homepage "https://fonts.google.com/specimen/Sunflower"

  font "Sunflower-Bold.ttf"
  font "Sunflower-Light.ttf"
  font "Sunflower-Medium.ttf"

  zap :not_required
end
