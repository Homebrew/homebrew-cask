cask "font-chiron-goround-tc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/chirongoroundtc/ChironGoRoundTC%5Bwght%5D.ttf"
  name "Chiron GoRound TC"
  desc "Rounded sans serif typeface for Traditional Chinese and Latin"
  homepage "https://fonts.google.com/specimen/Chiron+GoRound+TC"

  font "ChironGoRoundTC[wght].ttf"

  zap :not_required
end
