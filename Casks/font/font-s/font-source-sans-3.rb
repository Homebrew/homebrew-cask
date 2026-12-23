cask "font-source-sans-3" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sourcesans3"
  name "Source Sans 3"
  desc "Adobe sans serif designed for interface text"
  homepage "https://fonts.google.com/specimen/Source+Sans+3"

  font "SourceSans3-Italic[wght].ttf"
  font "SourceSans3[wght].ttf"

  zap :not_required
end
