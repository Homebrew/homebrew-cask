cask "font-content" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/content"
  name "Content"
  desc "Blackletter typeface for Khmer"
  homepage "https://fonts.google.com/specimen/Content"

  font "Content-Bold.ttf"
  font "Content-Regular.ttf"

  zap :not_required
end
