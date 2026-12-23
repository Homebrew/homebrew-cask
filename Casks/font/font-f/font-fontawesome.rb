cask "font-fontawesome" do
  version "7.3.1"
  sha256 "c61edde261707f33376a28e9a30bb8c70c1a20bf0bd975206b809f3b3b70add5"

  url "https://github.com/FortAwesome/Font-Awesome/releases/download/#{version}/fontawesome-free-#{version}-desktop.zip"
  name "Font Awesome"
  desc "Icon font for interface symbols and brand logos"
  homepage "https://fontawesome.com/"

  font "fontawesome-free-#{version}-desktop/otfs/Font Awesome #{version.major} Brands-Regular-400.otf"
  font "fontawesome-free-#{version}-desktop/otfs/Font Awesome #{version.major} Free-Regular-400.otf"
  font "fontawesome-free-#{version}-desktop/otfs/Font Awesome #{version.major} Free-Solid-900.otf"

  zap :not_required
end
