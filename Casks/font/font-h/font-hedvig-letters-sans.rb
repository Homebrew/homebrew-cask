cask "font-hedvig-letters-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hedvigletterssans/HedvigLettersSans-Regular.ttf"
  name "Hedvig Letters Sans"
  desc "Neo-grotesque sans serif typeface"
  homepage "https://fonts.google.com/specimen/Hedvig+Letters+Sans"

  font "HedvigLettersSans-Regular.ttf"

  zap :not_required
end
