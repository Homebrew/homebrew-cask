cask "font-noto-sans-glagolitic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansglagolitic/NotoSansGlagolitic-Regular.ttf"
  name "Noto Sans Glagolitic"
  desc "Sans serif typeface for Glagolitic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Glagolitic"

  font "NotoSansGlagolitic-Regular.ttf"

  zap :not_required
end
