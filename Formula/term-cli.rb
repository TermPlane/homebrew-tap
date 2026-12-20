# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.57.2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.57.2/term-0.57.2-darwin-aarch64.tar.gz"
    sha256 "d6d3b1e8468d9e021853e7fd1ace2b8e397136f66dffb39083af561b86878a03"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.57.2/term-0.57.2-darwin-x86_64.tar.gz"
    sha256 "9c43facaea89a3cb716845065c15bc9ee349a1d8f67dcb424ce35f89f4e0dd5c"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.57.2/term-0.57.2-linux-aarch64.tar.gz"
    sha256 "dd4f0c04e32449f0aad22665a330cd6fdd12bc48bcfa60a57d50df387ea6bfec"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.57.2/term-0.57.2-linux-x86_64.tar.gz"
    sha256 "2a453c4d86d3c852dbe1283f75aeb48f7283c5f164e3e2d9db8aa0dfc0e18311"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
