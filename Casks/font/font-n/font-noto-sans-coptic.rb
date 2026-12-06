cask "font-noto-sans-coptic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanscoptic/NotoSansCoptic-Regular.ttf"
  name "Noto Sans Coptic"
  desc "Sans serif typeface for Coptic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Coptic"

  font "NotoSansCoptic-Regular.ttf"

  zap :not_required
end
