cask "font-tac-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tacone/TacOne-Regular.ttf"
  name "Tac One"
  desc "Sans serif typeface"
  homepage "https://fonts.google.com/specimen/Tac+One"

  font "TacOne-Regular.ttf"

  zap :not_required
end
