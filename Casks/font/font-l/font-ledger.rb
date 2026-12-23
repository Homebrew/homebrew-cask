cask "font-ledger" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ledger/Ledger-Regular.ttf"
  name "Ledger"
  desc "Modern-face serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Ledger"

  font "Ledger-Regular.ttf"

  zap :not_required
end
