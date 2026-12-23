cask "font-sigmar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sigmar/Sigmar-Regular.ttf"
  name "Sigmar"
  desc "Humanist sans serif display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Sigmar"

  font "Sigmar-Regular.ttf"

  zap :not_required
end
