cask "font-karla-tamil-upright" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/karlatamilupright"
  name "Karla Tamil Upright"
  desc "Grotesque sans serif typeface for Tamil"
  homepage "https://fonts.google.com/specimen/Karla+Tamil+Upright"

  font "KarlaTamilUpright-Bold.ttf"
  font "KarlaTamilUpright-Regular.ttf"

  zap :not_required
end
