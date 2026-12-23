cask "font-kiwi-maru" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kiwimaru"
  name "Kiwi Maru"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Kiwi+Maru"

  font "KiwiMaru-Light.ttf"
  font "KiwiMaru-Medium.ttf"
  font "KiwiMaru-Regular.ttf"

  zap :not_required
end
