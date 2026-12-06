cask "font-kaiso" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/kaiso_next.zip"
  name "Kaiso"
  desc "Condensed Japanese display typeface built from straight strokes"
  homepage "https://moji-waku.com/kaiso/index.html"

  font "kaiso_next/Kaiso-Next-B.otf"

  zap :not_required
end
