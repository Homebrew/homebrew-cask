cask "font-noto-sans-vithkuqi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansvithkuqi/NotoSansVithkuqi%5Bwght%5D.ttf"
  name "Noto Sans Vithkuqi"
  desc "Sans serif typeface for Vithkuqi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Vithkuqi"

  font "NotoSansVithkuqi[wght].ttf"

  zap :not_required
end
