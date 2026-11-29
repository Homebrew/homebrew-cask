cask "font-klee-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kleeone"
  name "Klee One"
  desc "Handwritten typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Klee+One"

  font "KleeOne-Regular.ttf"
  font "KleeOne-SemiBold.ttf"

  zap :not_required
end
