cask "font-are-you-serious" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/areyouserious/AreYouSerious-Regular.ttf"
  name "Are You Serious"
  desc "Handwritten typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Are+You+Serious"

  font "AreYouSerious-Regular.ttf"

  zap :not_required
end
