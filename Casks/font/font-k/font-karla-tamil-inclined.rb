cask "font-karla-tamil-inclined" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/karlatamilinclined"
  name "Karla Tamil Inclined"
  desc "Grotesque sans serif typeface for Tamil"
  homepage "https://fonts.google.com/specimen/Karla+Tamil+Inclined"

  font "KarlaTamilInclined-Bold.ttf"
  font "KarlaTamilInclined-Regular.ttf"

  zap :not_required
end
