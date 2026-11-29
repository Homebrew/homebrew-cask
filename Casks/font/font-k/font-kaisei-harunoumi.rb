cask "font-kaisei-harunoumi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kaiseiharunoumi"
  name "Kaisei HarunoUmi"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Kaisei+HarunoUmi"

  font "KaiseiHarunoUmi-Bold.ttf"
  font "KaiseiHarunoUmi-Medium.ttf"
  font "KaiseiHarunoUmi-Regular.ttf"

  zap :not_required
end
