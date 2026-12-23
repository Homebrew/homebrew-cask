cask "font-rufina" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rufina"
  name "Rufina"
  desc "Didone serif typeface by Martin Sommaruga"
  homepage "https://fonts.google.com/specimen/Rufina"

  font "Rufina-Bold.ttf"
  font "Rufina-Regular.ttf"

  zap :not_required
end
