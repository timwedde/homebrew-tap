class Kestrel < Formula
  desc "Tailscale client and system daemon for macOS"
  homepage "https://github.com/timwedde/kestrel"
  head "https://github.com/timwedde/kestrel.git", branch: "master"

  depends_on "cmake" => :build
  depends_on "rust" => :build
  depends_on "node"
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args, "--bins"

    raycast = share/"kestrel/raycast"
    cd "integrations/raycast" do
      raycast.install "assets", "src", "package.json", "package-lock.json", "tsconfig.json"
    end
    cd raycast do
      system "npm", "ci", "--include=dev", "--ignore-scripts", "--no-audit", "--no-fund"
    end
  end

  service do
    run [opt_bin/"kestreld"]
    require_root true
    keep_alive true
  end

  test do
    assert_match "kestrel", shell_output("#{bin}/kestrel --version")
  end
end
