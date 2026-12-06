cask "font-noto-sans-symbols-2" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssymbols2/NotoSansSymbols2-Regular.ttf"
  name "Noto Sans Symbols 2"
  desc "Supplementary Noto font for pictographs, dingbats and other Unicode symbols"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Symbols+2"

  font "NotoSansSymbols2-Regular.ttf"

  zap :not_required
end
