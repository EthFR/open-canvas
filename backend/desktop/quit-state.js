"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.QuitPhase = void 0;
exports.getQuitPhase = getQuitPhase;
exports.setQuitPhase = setQuitPhase;
exports.isQuitting = isQuitting;
exports.isQuitApproved = isQuitApproved;
exports.cancelQuit = cancelQuit;
var QuitPhase;
(function (QuitPhase) {
    QuitPhase[QuitPhase["Idle"] = 0] = "Idle";
    QuitPhase[QuitPhase["ClosingWindows"] = 1] = "ClosingWindows";
    QuitPhase[QuitPhase["Approved"] = 2] = "Approved";
})(QuitPhase || (exports.QuitPhase = QuitPhase = {}));
let quitPhase = QuitPhase.Idle;
function getQuitPhase() {
    return quitPhase;
}
function setQuitPhase(phase) {
    quitPhase = phase;
}
function isQuitting() {
    return quitPhase !== QuitPhase.Idle;
}
function isQuitApproved() {
    return quitPhase === QuitPhase.Approved;
}
function cancelQuit() {
    quitPhase = QuitPhase.Idle;
}
