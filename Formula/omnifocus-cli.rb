class OmnifocusCli < Formula
  desc "Command-line interface for OmniFocus"
  homepage "https://github.com/maxboettinger/omnifocus-cli"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/maxboettinger/omnifocus-cli/releases/download/v0.3.0/of-darwin-arm64.tar.gz"
    sha256 "b1ab1c3dca97361ae6bb30d7809d81236df502bcbb86685b6435868d6a9552e6"
  else
    url "https://github.com/maxboettinger/omnifocus-cli/releases/download/v0.3.0/of-darwin-x64.tar.gz"
    sha256 "95c4e58608be22f026b55e8d3bf2b1974af377fced30ac62389aec02bff4135a"
  end

  def install
    bin.install "of"
    generate_completions_from_executable(bin/"of", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/of --version")
  end
end
