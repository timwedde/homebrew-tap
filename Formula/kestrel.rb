class Kestrel < Formula
  desc "Tailscale client and system daemon for macOS"
  homepage "https://github.com/timwedde/kestrel"
  url "https://github.com/timwedde/kestrel/releases/download/v0.1.1/kestrel-0.1.1-aarch64-apple-darwin.tar.gz"
  version "0.1.1"
  sha256 "876667a0b99a9ac6af4a27eab931a4715d32c59bc0569146e9cbfb365a3bd91f"

  depends_on "node"
  depends_on arch: :arm64
  depends_on macos: :ventura

  head do
    url "https://github.com/timwedde/kestrel.git", branch: "master"
    depends_on "cmake" => :build
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args, "--bins"
    else
      bin.install "kestrel", "kestreld"
    end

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
    assert_match "kestrel ", shell_output("#{bin}/kestrel --version")
    assert_match "kestreld ", shell_output("#{bin}/kestreld --version")
  end
end
