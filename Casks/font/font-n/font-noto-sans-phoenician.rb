cask "font-noto-sans-phoenician" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansphoenician/NotoSansPhoenician-Regular.ttf"
  name "Noto Sans Phoenician"
  desc "Sans serif typeface for Phoenician"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Phoenician"

  font "NotoSansPhoenician-Regular.ttf"

  zap :not_required
end
