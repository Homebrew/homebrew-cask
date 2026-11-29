cask "font-im-fell-english" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/imfellenglish"
  name "IM Fell English"
  desc "Serif text face based on the English size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+English"

  font "IMFeENit28P.ttf"
  font "IMFeENrm28P.ttf"

  zap :not_required
end
