cask "font-biz-udpgothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bizudpgothic"
  name "BIZ UDPGothic"
  desc "Sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/BIZ+UDPGothic"

  font "BIZUDPGothic-Bold.ttf"
  font "BIZUDPGothic-Regular.ttf"

  zap :not_required
end
