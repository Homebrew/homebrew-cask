cask "font-noto-sans-mro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmro/NotoSansMro-Regular.ttf"
  name "Noto Sans Mro"
  desc "Sans serif typeface for Mro"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Mro"

  font "NotoSansMro-Regular.ttf"

  zap :not_required
end
