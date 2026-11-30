cask "font-noto-sans-medefaidrin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmedefaidrin/NotoSansMedefaidrin%5Bwght%5D.ttf"
  name "Noto Sans Medefaidrin"
  desc "Sans serif typeface for Medefaidrin"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Medefaidrin"

  font "NotoSansMedefaidrin[wght].ttf"

  zap :not_required
end
