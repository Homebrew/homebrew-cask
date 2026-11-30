cask "font-mate-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/matesc/MateSC-Regular.ttf"
  name "Mate SC"
  desc "Venetian serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Mate+SC"

  font "MateSC-Regular.ttf"

  zap :not_required
end
