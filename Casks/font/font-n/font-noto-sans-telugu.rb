cask "font-noto-sans-telugu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstelugu/NotoSansTelugu%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Telugu"
  desc "Sans serif typeface for Telugu"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Telugu"

  font "NotoSansTelugu[wdth,wght].ttf"

  zap :not_required
end
