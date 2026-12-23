cask "font-updock" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/updock/Updock-Regular.ttf"
  name "Updock"
  desc "Formal connected script with nearly upright letterforms"
  homepage "https://fonts.google.com/specimen/Updock"

  font "Updock-Regular.ttf"

  zap :not_required
end
