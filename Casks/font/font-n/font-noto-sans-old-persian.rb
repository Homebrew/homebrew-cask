cask "font-noto-sans-old-persian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansoldpersian/NotoSansOldPersian-Regular.ttf"
  name "Noto Sans Old Persian"
  desc "Sans serif typeface for Old Persian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Old+Persian"

  font "NotoSansOldPersian-Regular.ttf"

  zap :not_required
end
