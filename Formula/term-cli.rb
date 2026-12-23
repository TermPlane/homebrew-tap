# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.63.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.63.1/term-0.63.1-darwin-aarch64.tar.gz"
    sha256 "fc01580134937e032a9984298719a49654827f66b692b30ac69f88d92c467ebb"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.63.1/term-0.63.1-darwin-x86_64.tar.gz"
    sha256 "b4633511ec35b8fc219b164cc8f9690a0bd8c15341043308d8566f3e75a52114"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.63.1/term-0.63.1-linux-aarch64.tar.gz"
    sha256 "316df1b9e1e7d61e7be09f16f2d1c747bb1885eb084c46b0130ca29814272c73"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.63.1/term-0.63.1-linux-x86_64.tar.gz"
    sha256 "e39bce69c359c85ca43bd7fc59d2525c15a013c64dfdf97779799f9ff56e1a7d"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
