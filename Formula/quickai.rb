class Quickai < Formula
  desc "Runs AI models on your own computer, with llama.cpp, Ollama or ComfyUI"
  homepage "https://quickai.everybodyai.dev/"
  url "https://github.com/everybodyai/quickai/releases/download/v0.2.18/quickai-0.2.18-linux-x86_64.tar.gz"
  version "0.2.18" # Homebrew would read 86.64 out of the file name
  sha256 "9d0157b3063d6dd56666a4635cafef2889286bc8885adf18171485bfac4df052"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :x86_64
  # the Mac app is this tap's cask, quickai-app
  depends_on :linux

  # The app looks for its speech program and the headless programs (remote/) next to its own executable, following
  # the link in bin.
  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"quickai"
  end

  def caveats
    <<~EOS
      Start QuickAI with: quickai
      On the first start it offers llama.cpp and models to download.
    EOS
  end

  test do
    # quickai itself opens a window, whatever it is given
    assert_path_exists bin/"quickai"
    assert_match version.to_s, shell_output("#{libexec}/remote/quickai-headless-linux-x86_64 --version")
  end
end
