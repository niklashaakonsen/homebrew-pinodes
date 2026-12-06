cask "pinodes" do
  version "0.3.0"
  sha256 "15e618e5a90f8116bc46a376f9cd580904c43949f29d31ac3fa891dcdb0e76c4"

  url "https://github.com/niklashaakonsen/homebrew-pinodes/releases/download/v#{version}/pinodes-#{version}-macos.zip"
  name "pinodes"
  desc "Live canvas of coding-agent sessions and their subagents"
  homepage "https://github.com/niklashaakonsen/homebrew-pinodes"

  depends_on macos: ">= :monterey"

  app "pinodes.app"
  binary "#{appdir}/pinodes.app/Contents/MacOS/pinodes"

  caveats <<~EOS
    This build of pinodes is not notarized, so macOS blocks its first launch.
    Open System Settings → Privacy & Security and choose "Open Anyway".
  EOS
end
