cask "font-strong" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/strong/Strong-Regular.ttf"
  name "Strong"
  desc "Geometric sans serif for headlines and navigation"
  homepage "https://fonts.google.com/specimen/Strong"

  font "Strong-Regular.ttf"

  zap :not_required
end
