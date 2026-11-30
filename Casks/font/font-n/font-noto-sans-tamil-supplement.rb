cask "font-noto-sans-tamil-supplement" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstamilsupplement/NotoSansTamilSupplement-Regular.ttf"
  name "Noto Sans Tamil Supplement"
  desc "Font for historical Tamil fractions, numerals and symbols"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Tamil+Supplement"

  font "NotoSansTamilSupplement-Regular.ttf"

  zap :not_required
end
