cask "llama-app" do
    version "0.52.0"
    sha256 "ae4ad0224db3c2e9c5e4b4eaa59d0b8fab6ee77cd7f6a2c34d066755c62e80ed"

    url "https://github.com/phkiener/Llama-macOS/releases/download/#{version}/Llama-#{version}.dmg"

    name "Llama"
    desc "Menu bar app for running local LLMs"
    homepage "https://github.com/phkiener/Llama-macOS/"

    livecheck do
        url :url
        strategy :github_latest
    end

    app "Llama.app"
    depends_on macos: :sequoia
    depends_on arch: :arm64

    uninstall login_item: "Llama"
end
