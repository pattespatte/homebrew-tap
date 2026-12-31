cask "doccompressor" do
  version "1.0.0"
  sha256 "8984be0354d0daaa8662059a736441f24c240e720768dcbbd7398b0393938619"

  url "https://github.com/pattespatte/DocCompressor/releases/download/v#{version}/DocCompressor-#{version}-macos.zip"
  name "DocCompressor"
  desc "Shrink DOCX, PPTX and XLSX files by compressing their embedded images"
  homepage "https://github.com/pattespatte/DocCompressor"

  depends_on macos: :ventura
  depends_on formula: "pngquant"

  app "DocCompressor.app"
  binary "#{appdir}/DocCompressor.app/Contents/MacOS/DocCompressor", target: "doccompressor"
end
