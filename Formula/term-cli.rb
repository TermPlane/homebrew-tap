# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.67.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.67.1/term-0.67.1-darwin-aarch64.tar.gz"
    sha256 "751ae64e206de712f07248a992ed900d0d40eac9d64d84c84b78f3698044bdd6"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.67.1/term-0.67.1-darwin-x86_64.tar.gz"
    sha256 "33dc7c80cb11e30c8c81669fe082ef4d7ddc0942e978402e80fe62acd7cb8a99"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.67.1/term-0.67.1-linux-aarch64.tar.gz"
    sha256 "039a3cf6fb4a70e3f47640aeb281966b94760d0a854ca5c1379cca7174a25d30"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.67.1/term-0.67.1-linux-x86_64.tar.gz"
    sha256 "a1c8e55500dbefb1c447c318894ad6f29c8f661cd1b7c8ce3f3f1451b52ce893"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
