cask "font-cormorant-upright" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cormorantupright"
  name "Cormorant Upright"
  desc "Old-style serif typeface by Christian Thalmann"
  homepage "https://fonts.google.com/specimen/Cormorant+Upright"

  font "CormorantUpright-Bold.ttf"
  font "CormorantUpright-Light.ttf"
  font "CormorantUpright-Medium.ttf"
  font "CormorantUpright-Regular.ttf"
  font "CormorantUpright-SemiBold.ttf"

  zap :not_required
end
