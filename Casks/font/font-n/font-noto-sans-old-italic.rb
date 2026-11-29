cask "font-noto-sans-old-italic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansolditalic/NotoSansOldItalic-Regular.ttf"
  name "Noto Sans Old Italic"
  desc "Sans serif typeface for Old Italic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Old+Italic"

  font "NotoSansOldItalic-Regular.ttf"

  zap :not_required
end
