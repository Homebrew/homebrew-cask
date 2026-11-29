cask "font-big-shoulders-text-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshoulderstextsc/BigShouldersTextSC%5Bwght%5D.ttf"
  name "Big Shoulders Text SC"
  desc "Condensed American Gothic text face with small capitals"
  homepage "https://github.com/xotypeco/big_shoulders"

  font "BigShouldersTextSC[wght].ttf"

  zap :not_required
end
