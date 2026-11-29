cask "font-host-grotesk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/hostgrotesk"
  name "Host Grotesk"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Host+Grotesk"

  font "HostGrotesk-Italic[wght].ttf"
  font "HostGrotesk[wght].ttf"

  zap :not_required
end
