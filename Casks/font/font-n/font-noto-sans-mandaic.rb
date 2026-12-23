cask "font-noto-sans-mandaic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmandaic/NotoSansMandaic-Regular.ttf"
  name "Noto Sans Mandaic"
  desc "Sans serif typeface for Mandaic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Mandaic"

  font "NotoSansMandaic-Regular.ttf"

  zap :not_required
end
