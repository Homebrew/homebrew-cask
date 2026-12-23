cask "font-noto-sans-kaithi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskaithi/NotoSansKaithi-Regular.ttf"
  name "Noto Sans Kaithi"
  desc "Sans serif typeface for Kaithi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Kaithi"

  font "NotoSansKaithi-Regular.ttf"

  zap :not_required
end
