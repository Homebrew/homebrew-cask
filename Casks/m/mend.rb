cask "mend" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "26.11.2"
  sha256 arm:          "99c5dece94036ff22ba377fc711676c2b12a32fcd676870c5e5941b72251032b",
         intel:        "68ee79f1b0a302b1d60392587cd60a5868b4343c03e8184c1142053125b7f390",
         x86_64_linux: "5df3c22336d06c4cc5aba224e261f0c7fd7977c0262da9ac0e424dabec9d94e1"

  on_linux do
    depends_on arch: :x86_64
  end

  url "https://downloads.mend.io/cli/#{os}_#{arch}/mend"
  name "mend"
  desc "Application security scanning CLI"
  homepage "https://www.mend.io/"

  livecheck do
    url "https://downloads.mend.io/matrix.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  binary "mend"

  zap trash: "~/.mend"
end
