cask "font-kaisei-decol" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kaiseidecol"
  name "Kaisei Decol"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Kaisei+Decol"

  font "KaiseiDecol-Bold.ttf"
  font "KaiseiDecol-Medium.ttf"
  font "KaiseiDecol-Regular.ttf"

  zap :not_required
end
