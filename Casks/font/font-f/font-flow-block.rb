cask "font-flow-block" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/flowblock/FlowBlock-Regular.ttf"
  name "Flow Block"
  desc "Wireframe font that draws blocks in place of text"
  homepage "https://fonts.google.com/specimen/Flow+Block"

  font "FlowBlock-Regular.ttf"

  zap :not_required
end
