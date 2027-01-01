class Nativane < Formula
  desc "Inspects and operates running native applications written with Nativane"
  homepage "https://nativane.dev"
  url "https://static.crates.io/crates/nativane-cli/nativane-cli-0.2.0.crate"
  sha256 "f5bb5b9e9b6e41a7893970f88914fd0a8d6293898373e395327a1b2bfd8429f1"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nativane --version")
    system bin/"nativane", "skill", "install", "--language", "rust"
    assert_path_exists testpath/".agents/skills/nativane/SKILL.md"
  end
end
