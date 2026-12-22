class Reclaimdev < Formula
  desc "Find and reclaim disk space used by WSL and Docker disks, package caches and node_modules"
  homepage "https://github.com/Mayanknishad9/reclaimdev"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.2/reclaimdev_v0.1.2_darwin_arm64"
      sha256 "1d3d8a92bfb6088d28e201f1213716acd0ffd91af756d1d06067e92722fdaf72"

      def install
        bin.install "reclaimdev_v0.1.2_darwin_arm64" => "reclaimdev"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.2/reclaimdev_v0.1.2_darwin_amd64"
      sha256 "12f15d2b90641c342ef40685cd7f37d181ef3734c92fdf623378c053171e6982"

      def install
        bin.install "reclaimdev_v0.1.2_darwin_amd64" => "reclaimdev"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.2/reclaimdev_v0.1.2_linux_arm64"
      sha256 "aaade9a3c90a3a2dc37c452143e9f710d37f1bade843cc7db0e683265973e42d"

      def install
        bin.install "reclaimdev_v0.1.2_linux_arm64" => "reclaimdev"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.2/reclaimdev_v0.1.2_linux_amd64"
      sha256 "40287b6619e20ec0fb2ee7db512ba69d354053341ad52885f7f45589e9bfde06"

      def install
        bin.install "reclaimdev_v0.1.2_linux_amd64" => "reclaimdev"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaimdev version")
  end
end
