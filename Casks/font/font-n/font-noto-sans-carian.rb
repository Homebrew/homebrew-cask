cask "font-noto-sans-carian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanscarian/NotoSansCarian-Regular.ttf"
  name "Noto Sans Carian"
  desc "Sans serif typeface for Carian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Carian"

  font "NotoSansCarian-Regular.ttf"

  zap :not_required
end
