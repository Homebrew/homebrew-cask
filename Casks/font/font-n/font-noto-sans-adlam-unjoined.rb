cask "font-noto-sans-adlam-unjoined" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansadlamunjoined/NotoSansAdlamUnjoined%5Bwght%5D.ttf"
  name "Noto Sans Adlam Unjoined"
  desc "Sans serif typeface with unjoined Adlam letters"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Adlam+Unjoined"

  font "NotoSansAdlamUnjoined[wght].ttf"

  zap :not_required
end
