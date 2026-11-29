cask "font-noto-sans-cuneiform" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanscuneiform/NotoSansCuneiform-Regular.ttf"
  name "Noto Sans Cuneiform"
  desc "Sans serif typeface for Cuneiform"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Cuneiform"

  font "NotoSansCuneiform-Regular.ttf"

  zap :not_required
end
