cask "textencoder" do
  version "1.0.1"
  sha256 "c2cf3df190aa8f86f629711a855323af1f7a756f65f8b8cbc8592902cecf2c0a"

  url "https://github.com/pattespatte/textencoder/releases/download/v#{version}/TextEncoder-#{version}-macos.zip"
  name "TextEncoder"
  desc "Convert text files between common character encodings"
  homepage "https://github.com/pattespatte/textencoder"

  depends_on macos: :sonoma

  app "TextEncoder.app"
end
