cask "font-noto-sans-wancho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanswancho/NotoSansWancho-Regular.ttf"
  name "Noto Sans Wancho"
  desc "Sans serif typeface for Wancho"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Wancho"

  font "NotoSansWancho-Regular.ttf"

  zap :not_required
end
