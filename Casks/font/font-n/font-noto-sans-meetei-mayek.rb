cask "font-noto-sans-meetei-mayek" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmeeteimayek/NotoSansMeeteiMayek%5Bwght%5D.ttf"
  name "Noto Sans Meetei Mayek"
  desc "Sans serif typeface for Meetei Mayek"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Meetei+Mayek"

  font "NotoSansMeeteiMayek[wght].ttf"

  zap :not_required
end
