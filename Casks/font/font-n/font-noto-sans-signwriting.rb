cask "font-noto-sans-signwriting" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssignwriting/NotoSansSignWriting-Regular.ttf"
  name "Noto Sans SignWriting"
  desc "Font for writing sign languages in Sutton SignWriting notation"
  homepage "https://fonts.google.com/specimen/Noto+Sans+SignWriting"

  font "NotoSansSignWriting-Regular.ttf"

  zap :not_required
end
