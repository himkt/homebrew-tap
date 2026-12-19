class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.39.2.tar.gz"
  sha256 "3ba0b289e0cdbd3e2d0edad90dcb66065e22bcb06bcd1a6ef349ed188cb893af"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.39.2"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "b3d7a31b974d91dae3be10e1d36c636fe753941659b9adcb3c476611c4c4b587"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "37517664ed2ffa5ac5ecdb2799e3cabdda8164f374e1562ae9222259bc14feae"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "7810513a64cf1f288fff851eeebfdff648ba514ed79fade250743d3c472194a2"
  end

  # mise.toml pins the whole toolchain (node, pnpm, rust, zig), so it is the only build dep
  depends_on "mise" => :build

  def install
    ENV["MISE_DATA_DIR"] = buildpath/".mise/data"
    ENV["MISE_CACHE_DIR"] = buildpath/".mise/cache"
    ENV["MISE_STATE_DIR"] = buildpath/".mise/state"
    ENV["MISE_CONFIG_DIR"] = buildpath/".mise/config"
    ENV["MISE_YES"] = "1"
    system "mise", "trust", "--all"
    system "mise", "install"
    system "mise", "run", "//admin:install"
    system "mise", "run", "//cafleet:build"
    bin.install "cafleet/target/release/cafleet"
  end
end
