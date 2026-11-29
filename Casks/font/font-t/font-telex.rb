cask "font-telex" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/telex/Telex-Regular.ttf"
  name "Telex"
  desc "Humanist sans serif typeface by HT Fonts and Andres Torresi"
  homepage "https://fonts.google.com/specimen/Telex"

  font "Telex-Regular.ttf"

  zap :not_required
end
