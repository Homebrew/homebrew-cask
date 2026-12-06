cask "font-im-fell-double-pica" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/imfelldoublepica"
  name "IM Fell Double Pica"
  desc "Serif text face based on the Double Pica size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+Double+Pica"

  font "IMFELLDoublePica-Italic.ttf"
  font "IMFELLDoublePica-Regular.ttf"

  zap :not_required
end
