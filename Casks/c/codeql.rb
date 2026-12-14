cask "codeql" do
  arch arm: on_system_conditional(macos: "64", linux: "-arm64"), intel: "64"
  os macos: "osx", linux: "linux"

  version "2.27.7"
  sha256 arm:          "855d710fe2e199b9361778e758b9db3e14c2e132ecb3786f94fc1163af2f45df",
         intel:        "855d710fe2e199b9361778e758b9db3e14c2e132ecb3786f94fc1163af2f45df",
         arm64_linux:  "124892b1434a922e32f47af6a96307bf2d7d1a65cc4bc8e2e0bc832ea01b70a4",
         x86_64_linux: "f325d37889af1cc74222b40cf6e2fd4c399dde5b93783ddda8c268165823901f"

  url "https://github.com/github/codeql-cli-binaries/releases/download/v#{version}/codeql-#{os}#{arch}.zip"
  name "CodeQL"
  desc "Semantic code analysis engine"
  homepage "https://codeql.github.com/"

  binary "#{staged_path}/codeql/codeql"

  zap trash: "~/.codeql"
end
