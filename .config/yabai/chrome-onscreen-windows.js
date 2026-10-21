// Query WindowServer directly: yabai reports placeholder visibility values for
// windows without AX references. This requires no System Events automation.
ObjC.import('CoreGraphics');
function run() {
    const windows = ObjC.deepUnwrap(ObjC.castRefToObject($.CGWindowListCopyWindowInfo(17, 0)));
    return JSON.stringify(windows
        .filter(w => w.kCGWindowOwnerName === 'Google Chrome' && w.kCGWindowLayer === 0)
        .map(w => w.kCGWindowNumber));
}
