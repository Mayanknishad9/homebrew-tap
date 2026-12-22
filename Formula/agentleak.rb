class Agentleak < Formula
  desc "Find the API keys and passwords AI coding agents saved in their session logs, and redact them"
  homepage "https://github.com/Mayanknishad9/agentleak"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.4.0/agentleak_darwin_arm64"
      sha256 "c6f453035acff381126942cf258bc27d6b1002eb6c2388653d5e1fe4f497caaf"

      def install
        bin.install "agentleak_darwin_arm64" => "agentleak"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.4.0/agentleak_darwin_amd64"
      sha256 "5c6caff759fb923dae4cead77e64d941abb3b40adea8fcc534600b9171fbfa3e"

      def install
        bin.install "agentleak_darwin_amd64" => "agentleak"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.4.0/agentleak_linux_arm64"
      sha256 "18a7e44989d5f1746e6fb9d7abd03ca6a630ddec5fa2693a1e625d2238229462"

      def install
        bin.install "agentleak_linux_arm64" => "agentleak"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.4.0/agentleak_linux_amd64"
      sha256 "55e0db8385a4f0f4d07010175d2713ecde7350fdf2b065e148b3204aba679c93"

      def install
        bin.install "agentleak_linux_amd64" => "agentleak"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentleak version")
  end
end
