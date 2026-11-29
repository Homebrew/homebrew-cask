cask "font-noto-sans-ugaritic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansugaritic/NotoSansUgaritic-Regular.ttf"
  name "Noto Sans Ugaritic"
  desc "Sans serif typeface for Ugaritic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Ugaritic"

  font "NotoSansUgaritic-Regular.ttf"

  zap :not_required
end
