cask "quickai-app" do
  version "0.2.18"
  sha256 "7b12d2e165da97dd2c36932c8d038cf13d6d9c1a21606c6af244f567869648c4"

  url "https://github.com/everybodyai/quickai/releases/download/v#{version}/quickai-#{version}-macos-universal.dmg"
  name "QuickAI"
  desc "Runs AI models on your own computer, with llama.cpp, Ollama or ComfyUI"
  homepage "https://quickai.everybodyai.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "QuickAI.app"

  zap trash: "~/.quickai"

  caveats <<~EOS
    QuickAI for macOS has not been tried on a real Mac yet. It needs macOS 13.3 or later.

    It is not signed with an Apple Developer ID, so macOS will not open it the first time. To allow it, open
    System Settings > Privacy & Security, scroll down to the line about QuickAI and press Open Anyway.
  EOS
end
