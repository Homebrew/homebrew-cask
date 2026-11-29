cask "font-noto-sans-meroitic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmeroitic/NotoSansMeroitic-Regular.ttf"
  name "Noto Sans Meroitic"
  desc "Sans serif typeface for Meroitic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Meroitic"

  font "NotoSansMeroitic-Regular.ttf"

  zap :not_required
end
