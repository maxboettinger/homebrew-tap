class OmnifocusCli < Formula
  desc "Command-line interface for OmniFocus"
  homepage "https://github.com/maxboettinger/omnifocus-cli"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/maxboettinger/omnifocus-cli/releases/download/v0.1.0/of-darwin-arm64.tar.gz"
    sha256 "d4e4628776f12d8a642800ec97078da4fd0d0eb8225db8dd91eb8c941199786f"
  end

  on_intel do
    url "https://github.com/maxboettinger/omnifocus-cli/releases/download/v0.1.0/of-darwin-x64.tar.gz"
    sha256 "25943f8deb9bf4e69571406ced35c104288df89f39a0b732e838db0eaecdbbbb"
  end

  def install
    bin.install "of"
    generate_completions_from_executable(bin/"of", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/of --version")
  end
end
