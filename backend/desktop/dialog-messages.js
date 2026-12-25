"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.fileFilterMessages = exports.cloudDocumentDeletedMessages = exports.signedOutSaveMessages = exports.dialogMessages = void 0;
exports.formatSaveFailureCause = formatSaveFailureCause;
exports.formatSaveFailureDetail = formatSaveFailureDetail;
const i18n_1 = require("@ha/i18n");
const shared_1 = require("@ha/shared");
exports.dialogMessages = (0, i18n_1.defineMessages)({
    ok: { id: "desktop.dialog.ok", defaultMessage: "OK" },
    cancel: { id: "desktop.dialog.cancel", defaultMessage: "Cancel" },
});
// A cloud tab closing because the account that opened it isn't signed in.
exports.signedOutSaveMessages = (0, i18n_1.defineMessages)({
    failed: {
        id: "desktop.signedOutSaveFailed.title",
        defaultMessage: "OpenCanvas couldn't save your changes to {name}.",
    },
});
exports.cloudDocumentDeletedMessages = (0, i18n_1.defineMessages)({
    title: {
        id: "desktop.cloudDocumentDeleted.title",
        defaultMessage: "“{name}” has been deleted.",
    },
    closingDetail: {
        id: "desktop.cloudDocumentDeleted.closingDetail",
        defaultMessage: "It was deleted from the OpenCanvas cloud for everyone, so this tab closes.",
    },
});
const saveFailureMessages = (0, i18n_1.defineMessages)({
    diskFullCause: {
        id: "desktop.saveFailure.diskFull",
        defaultMessage: "The disk is full.",
    },
    freeSpaceAdvice: {
        id: "desktop.saveFailure.freeSpaceAdvice",
        defaultMessage: "Free up space and try again.",
    },
    notPermittedCause: {
        id: "desktop.saveFailure.notPermitted",
        defaultMessage: "You don't have permission to save here.",
    },
    readOnlyDiskCause: {
        id: "desktop.saveFailure.readOnlyDisk",
        defaultMessage: "This disk is read only.",
    },
    folderMissingCause: {
        id: "desktop.saveFailure.folderMissing",
        defaultMessage: "This folder no longer exists.",
    },
    saveAsAdvice: {
        id: "desktop.saveFailure.saveAsAdvice",
        defaultMessage: "Use File > Save As to pick another location.",
    },
    fileInUseCause: {
        id: "desktop.saveFailure.fileInUse",
        defaultMessage: "Another program is using this file.",
    },
    closeProgramAdvice: {
        id: "desktop.saveFailure.closeProgramAdvice",
        defaultMessage: "Close that program and try again.",
    },
    documentUnreadableCause: {
        id: "desktop.saveFailure.documentUnreadable",
        defaultMessage: "Something went wrong while preparing your document.",
    },
    writeFailedCause: {
        id: "desktop.saveFailure.writeFailed",
        defaultMessage: "Something went wrong while writing the file.",
    },
    tryAgainAdvice: {
        id: "desktop.saveFailure.tryAgainAdvice",
        defaultMessage: "Try saving again.",
    },
});
function saveFailureCopy(failure) {
    switch (failure) {
        case shared_1.DocumentSaveResult.DiskFull:
            return {
                cause: saveFailureMessages.diskFullCause,
                advice: saveFailureMessages.freeSpaceAdvice,
            };
        case shared_1.DocumentSaveResult.NotPermitted:
            return {
                cause: saveFailureMessages.notPermittedCause,
                advice: saveFailureMessages.saveAsAdvice,
            };
        case shared_1.DocumentSaveResult.ReadOnlyDisk:
            return {
                cause: saveFailureMessages.readOnlyDiskCause,
                advice: saveFailureMessages.saveAsAdvice,
            };
        case shared_1.DocumentSaveResult.FolderMissing:
            return {
                cause: saveFailureMessages.folderMissingCause,
                advice: saveFailureMessages.saveAsAdvice,
            };
        case shared_1.DocumentSaveResult.FileInUse:
            return {
                cause: saveFailureMessages.fileInUseCause,
                advice: saveFailureMessages.closeProgramAdvice,
            };
        case shared_1.DocumentSaveResult.DocumentUnreadable:
            return {
                cause: saveFailureMessages.documentUnreadableCause,
                advice: saveFailureMessages.tryAgainAdvice,
            };
        case shared_1.DocumentSaveResult.WriteFailed:
        case shared_1.DocumentSaveResult.Saved:
        case shared_1.DocumentSaveResult.Cancelled:
        case shared_1.DocumentSaveResult.NothingToSave:
            return {
                cause: saveFailureMessages.writeFailedCause,
                advice: saveFailureMessages.tryAgainAdvice,
            };
        default: {
            const missing = failure;
            throw new Error(`Unhandled save result: ${missing}`);
        }
    }
}
function formatSaveFailureCause(failure) {
    return (0, i18n_1.getIntl)().formatMessage(saveFailureCopy(failure).cause);
}
function formatSaveFailureDetail(failure, backupResult) {
    const intl = (0, i18n_1.getIntl)();
    const copy = saveFailureCopy(failure);
    const problem = intl.formatMessage({
        id: "desktop.saveFailure.problem",
        defaultMessage: "{cause} {advice}",
        description: "Joins the reason a save failed with what to do about it",
    }, {
        cause: intl.formatMessage(copy.cause),
        advice: intl.formatMessage(copy.advice),
    });
    switch (backupResult) {
        case shared_1.DocumentSaveResult.Saved:
        case shared_1.DocumentSaveResult.NothingToSave:
            return problem;
        default:
            return intl.formatMessage({
                id: "desktop.saveFailure.notBackedUp",
                defaultMessage: "{problem} Your changes aren't saved anywhere yet, so keep this window open until they are.",
            }, { problem });
    }
}
exports.fileFilterMessages = (0, i18n_1.defineMessages)({
    designFiles: {
        id: "desktop.fileDialog.designFiles",
        defaultMessage: "OpenCanvas Design Files",
    },
    libraries: {
        id: "desktop.fileDialog.libraries",
        defaultMessage: "OpenCanvas Libraries",
    },
});
