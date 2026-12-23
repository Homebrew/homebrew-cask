cask "font-noto-sans-symbols" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssymbols/NotoSansSymbols%5Bwght%5D.ttf"
  name "Noto Sans Symbols"
  desc "Font for Unicode symbols including arrows and technical notation"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Symbols"

  font "NotoSansSymbols[wght].ttf"

  zap :not_required
end
