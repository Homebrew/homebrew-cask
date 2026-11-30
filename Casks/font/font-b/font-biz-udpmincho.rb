cask "font-biz-udpmincho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bizudpmincho"
  name "BIZ UDPMincho"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/BIZ+UDPMincho"

  font "BIZUDPMincho-Bold.ttf"
  font "BIZUDPMincho-Regular.ttf"

  zap :not_required
end
