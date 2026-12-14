class OmnifocusCli < Formula
  desc "Command-line interface for OmniFocus"
  homepage "https://github.com/maxboettinger/omnifocus-cli"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/maxboettinger/omnifocus-cli/releases/download/v0.4.0/of-darwin-arm64.tar.gz"
    sha256 "5f9e3a1606957b8f5bbe107c726f08e5a53ba290a641bd048f847b5d85efa848"
  else
    url "https://github.com/maxboettinger/omnifocus-cli/releases/download/v0.4.0/of-darwin-x64.tar.gz"
    sha256 "18e496fdac29d837a372c0cf223d1886f2c87e3669d4a4b4d48d0b05097dda12"
  end

  def install
    bin.install "of"
    generate_completions_from_executable(bin/"of", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/of --version")
  end
end
