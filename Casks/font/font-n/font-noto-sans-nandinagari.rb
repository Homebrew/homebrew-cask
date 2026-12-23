cask "font-noto-sans-nandinagari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansnandinagari/NotoSansNandinagari-Regular.ttf"
  name "Noto Sans Nandinagari"
  desc "Sans serif typeface for Nandinagari"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Nandinagari"

  font "NotoSansNandinagari-Regular.ttf"

  zap :not_required
end
