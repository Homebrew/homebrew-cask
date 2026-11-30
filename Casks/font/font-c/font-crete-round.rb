cask "font-crete-round" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/creteround"
  name "Crete Round"
  desc "Clarendon-style slab serif typeface by TypeTogether"
  homepage "https://fonts.google.com/specimen/Crete+Round"

  font "CreteRound-Italic.ttf"
  font "CreteRound-Regular.ttf"

  zap :not_required
end
