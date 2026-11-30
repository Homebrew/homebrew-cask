cask "font-noto-sans-batak" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansbatak/NotoSansBatak-Regular.ttf"
  name "Noto Sans Batak"
  desc "Sans serif typeface for Batak"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Batak"

  font "NotoSansBatak-Regular.ttf"

  zap :not_required
end
