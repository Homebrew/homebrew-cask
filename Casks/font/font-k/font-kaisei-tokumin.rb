cask "font-kaisei-tokumin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kaiseitokumin"
  name "Kaisei Tokumin"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Kaisei+Tokumin"

  font "KaiseiTokumin-Bold.ttf"
  font "KaiseiTokumin-ExtraBold.ttf"
  font "KaiseiTokumin-Medium.ttf"
  font "KaiseiTokumin-Regular.ttf"

  zap :not_required
end
