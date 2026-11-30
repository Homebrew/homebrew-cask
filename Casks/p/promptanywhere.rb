cask "promptanywhere" do
  version "1.5.2"
  sha256 "35956d19dce1f2709b01b5d160b77f2d77bda93ce792a3ef769b2e7c1d868ec2"

  url "https://suihuan.sujiang.store/promptanywhere/dist/PromptAnywhere-#{version}.dmg"
  name "PromptAnywhere"
  desc "AI text rewriting triggered by triple-space in any input field"
  homepage "https://suihuan.sujiang.store/"

  livecheck do
    url "https://suihuan.sujiang.store/promptanywhere/dist/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "PromptAnywhere.app"
end
