cask "font-flow-circular" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/flowcircular/FlowCircular-Regular.ttf"
  name "Flow Circular"
  desc "Wireframe font that replaces text with circular strokes"
  homepage "https://fonts.google.com/specimen/Flow+Circular"

  font "FlowCircular-Regular.ttf"

  zap :not_required
end
