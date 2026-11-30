cask "font-ntr" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ntr/NTR-Regular.ttf"
  name "NTR"
  desc "Rounded sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/NTR"

  font "NTR-Regular.ttf"

  zap :not_required
end
