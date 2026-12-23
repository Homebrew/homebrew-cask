cask "font-dongle" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/dongle"
  name "Dongle"
  desc "Rounded sans serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Dongle"

  font "Dongle-Bold.ttf"
  font "Dongle-Light.ttf"
  font "Dongle-Regular.ttf"

  zap :not_required
end
