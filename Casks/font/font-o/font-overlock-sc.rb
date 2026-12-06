cask "font-overlock-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/overlocksc/OverlockSC-Regular.ttf"
  name "Overlock SC"
  desc "Humanist sans serif display typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Overlock+SC"

  font "OverlockSC-Regular.ttf"

  zap :not_required
end
