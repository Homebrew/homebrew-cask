cask "font-noto-sans-math" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmath/NotoSansMath-Regular.ttf"
  name "Noto Sans Math"
  desc "Font for typesetting mathematical symbols and expressions"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Math"

  font "NotoSansMath-Regular.ttf"

  zap :not_required
end
