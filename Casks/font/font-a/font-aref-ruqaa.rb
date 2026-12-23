cask "font-aref-ruqaa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/arefruqaa"
  name "Aref Ruqaa"
  desc "Venetian serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Aref+Ruqaa"

  font "ArefRuqaa-Bold.ttf"
  font "ArefRuqaa-Regular.ttf"

  zap :not_required
end
