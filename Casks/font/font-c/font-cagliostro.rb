cask "font-cagliostro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cagliostro/Cagliostro-Regular.ttf"
  name "Cagliostro"
  desc "Humanist sans serif typeface by MADType"
  homepage "https://fonts.google.com/specimen/Cagliostro"

  font "Cagliostro-Regular.ttf"

  zap :not_required
end
