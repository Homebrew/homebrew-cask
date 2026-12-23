cask "font-nevermind" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/nevermind"
  name "Nevermind"
  desc "Sans serif typeface for Latin, Cyrillic and Greek"
  homepage "https://github.com/lamzhonghang/nevermind"

  font "Nevermind-Italic[wght].ttf"
  font "Nevermind[wght].ttf"

  zap :not_required
end
