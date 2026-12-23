cask "font-varela-round" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/varelaround/VarelaRound-Regular.ttf"
  name "Varela Round"
  desc "Rounded sans serif typeface by Joe Prince"
  homepage "https://fonts.google.com/specimen/Varela+Round"

  font "VarelaRound-Regular.ttf"

  zap :not_required
end
