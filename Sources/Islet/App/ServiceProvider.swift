import AppKit

/// Answers Islet's entries in the Services menu, which Finder also shows at the bottom of its
/// right-click menu: "Add to Islet" for files, folders and selected text, and "New Folder Inside".
final class ServiceProvider: NSObject {
    private let model: IslandModel

    init(model: IslandModel) { self.model = model }

    @objc(addToShelf:userData:error:)
    func addToShelf(_ pasteboard: NSPasteboard, userData: String?, error: AutoreleasingUnsafeMutablePointer<NSString>) {
        MainActor.assumeIsolated { _ = model.shelf.addFromPasteboard(pasteboard) }
    }

    /// Like Windows' New → Folder: a new folder inside each selected folder (or next to a selected
    /// file), selected in Finder so Return renames it.
    @objc(newFolderInside:userData:error:)
    func newFolderInside(_ pasteboard: NSPasteboard, userData: String?, error: AutoreleasingUnsafeMutablePointer<NSString>) {
        let selected = pasteboard.readObjects(forClasses: [NSURL.self], options: [.urlReadingFileURLsOnly: true]) as? [URL] ?? []
        var created: [URL] = []
        for parent in Set(selected.map(Self.containingFolder)) {
            if let folder = Self.makeFolder(in: parent) { created.append(folder) }
        }
        if created.isEmpty {
            error.pointee = String(localized: "Islet couldn't create a folder there.") as NSString
        } else {
            NSWorkspace.shared.activateFileViewerSelecting(created)
        }
    }

    private static func containingFolder(of url: URL) -> URL {
        let values = try? url.resourceValues(forKeys: [.isDirectoryKey, .isPackageKey])
        let isFolder = values?.isDirectory == true && values?.isPackage != true
        return isFolder ? url : url.deletingLastPathComponent()
    }

    /// "untitled folder", then "untitled folder 2" and so on, the way Finder names them.
    static func makeFolder(in parent: URL) -> URL? {
        let base = String(localized: "untitled folder")
        var url = parent.appendingPathComponent(base, isDirectory: true)
        var counter = 2
        while FileManager.default.fileExists(atPath: url.path) {
            url = parent.appendingPathComponent("\(base) \(counter)", isDirectory: true)
            counter += 1
        }
        do {
            try FileManager.default.createDirectory(at: url, withIntermediateDirectories: false)
            return url
        } catch {
            return nil
        }
    }
}
