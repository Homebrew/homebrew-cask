cask "font-noto-sans-old-turkic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansoldturkic/NotoSansOldTurkic-Regular.ttf"
  name "Noto Sans Old Turkic"
  desc "Sans serif typeface for Old Turkic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Old+Turkic"

  font "NotoSansOldTurkic-Regular.ttf"

  zap :not_required
end
