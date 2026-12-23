cask "font-noto-serif-dives-akuru" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifdivesakuru/NotoSerifDivesAkuru-Regular.ttf"
  name "Noto Serif Dives Akuru"
  desc "Serif typeface for Dives Akuru"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Dives+Akuru"

  font "NotoSerifDivesAkuru-Regular.ttf"

  zap :not_required
end
