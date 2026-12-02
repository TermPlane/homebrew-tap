# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.46.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.46.0/term-0.46.0-darwin-aarch64.tar.gz"
    sha256 "41bbbacc706ef4e1cd2a5d817b948cc972aacec2ac465db1e57067ca3e233d04"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.46.0/term-0.46.0-darwin-x86_64.tar.gz"
    sha256 "06234faa3a03ac5fd34f4b935f15f8fd43479ebb75c829b10a1d00b98b88cd88"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.46.0/term-0.46.0-linux-aarch64.tar.gz"
    sha256 "e2fd13ddc9928d3dd172ff78387237759ec29e70daf54d0aed0e16bd4efdc593"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.46.0/term-0.46.0-linux-x86_64.tar.gz"
    sha256 "3190375cd37ac01475d04e1bd8688d653e08dd681548666ccfad986bba2f99de"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
