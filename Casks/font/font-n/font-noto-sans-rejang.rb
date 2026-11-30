cask "font-noto-sans-rejang" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansrejang/NotoSansRejang-Regular.ttf"
  name "Noto Sans Rejang"
  desc "Sans serif typeface for Rejang"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Rejang"

  font "NotoSansRejang-Regular.ttf"

  zap :not_required
end
