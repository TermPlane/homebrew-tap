# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.57.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.57.1/term-0.57.1-darwin-aarch64.tar.gz"
    sha256 "39cbe4136aabb4dd6a5c2a64d0f3d88ebab9f0bdfcc409c922bac4b0b524b580"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.57.1/term-0.57.1-darwin-x86_64.tar.gz"
    sha256 "ca7aaff9d78d68856d959ab9409ae8fdb5d2111605a6b964b2012cee508ad671"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.57.1/term-0.57.1-linux-aarch64.tar.gz"
    sha256 "6aae8dbf70f762684a692899578c244ca523bfda0572f5f4e6f20e97ebb54d02"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.57.1/term-0.57.1-linux-x86_64.tar.gz"
    sha256 "37a5be1941e777f3721a1aaf2264608a6efb561d2a67e6b8fbbdcc7c68ae21d5"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
