cask "font-cantora-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cantoraone/CantoraOne-Regular.ttf"
  name "Cantora One"
  desc "Humanist sans serif typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Cantora+One"

  font "CantoraOne-Regular.ttf"

  zap :not_required
end
