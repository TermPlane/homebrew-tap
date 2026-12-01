# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.43.6"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.43.6/term-0.43.6-darwin-aarch64.tar.gz"
    sha256 "f8ea94af019af3d006b4480583892568d05e848d5b59dc2b6561610aea6218cd"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.43.6/term-0.43.6-darwin-x86_64.tar.gz"
    sha256 "f5117826950d6aa5d5c807515259abb56e340548242ed40087bd1755b17477ed"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.43.6/term-0.43.6-linux-aarch64.tar.gz"
    sha256 "cefaab8a25b029dd4463b185d98db3b9d5da9ec8bf1fa6e48e8e6f4f8be0d320"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.43.6/term-0.43.6-linux-x86_64.tar.gz"
    sha256 "af54b2ac1b022b2bfc7d12279650d352c6743cea6f282cc18f77951bc7015b48"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
