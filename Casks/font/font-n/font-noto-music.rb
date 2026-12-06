cask "font-noto-music" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notomusic/NotoMusic-Regular.ttf"
  name "Noto Music"
  desc "Font for Western, Byzantine and ancient Greek musical notation"
  homepage "https://fonts.google.com/specimen/Noto+Music"

  font "NotoMusic-Regular.ttf"

  zap :not_required
end
