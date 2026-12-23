cask "font-oxygen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/oxygen"
  name "Oxygen"
  desc "Humanist sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Oxygen"

  font "Oxygen-Bold.ttf"
  font "Oxygen-Light.ttf"
  font "Oxygen-Regular.ttf"

  zap :not_required
end
