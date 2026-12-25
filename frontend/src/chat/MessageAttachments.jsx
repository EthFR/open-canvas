import {
  ChatImage,
  ChevronsUpDownIcon,
  FileIcon,
  FileTextIcon,
  FormattedMessage,
  ImageIcon,
  LoaderCircleIcon,
  Mu,
  PaperclipIcon,
  RJ,
  React,
  WorkspaceContext,
} from "../runtime.js";

function Attachments({ messageId, files }) {
  let [value, value2] = RJ(messageId),
    handleToggleExpanded = (arg1) => {
      let value3 = new Set(value.expandedAttachments);
      value3.has(arg1) ? value3.delete(arg1) : value3.add(arg1);
      value2({
        expandedAttachments: value3,
      });
    };
  return (
    <div className="flex w-full justify-end">
      <div className="w-full max-w-[85%] rounded-md px-2 py-1.5 text-[13px] border border-zinc-200 dark:border-zinc-700/50">
        <div className="flex items-center gap-1.5 mb-1.5">
          <PaperclipIcon className="w-3 h-3 text-foreground/50" />
          <span className="text-foreground/70 font-medium text-xxs">
            <FormattedMessage
              id="agent.attachments.title"
              defaultMessage="{count, plural, one {Attachment} other {Attachments}}"
              values={{
                count: files.length,
              }}
            />
          </span>
        </div>
        <div className="flex flex-col gap-2">
          {files.map((item, index) => (
            <div key={`${item.name}-${index}`}>
              <AttachmentRow
                file={item}
                index={index}
                isExpanded={value.expandedAttachments.has(index)}
                onToggleExpanded={handleToggleExpanded}
              />
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}

function AttachmentRow({ file, index, isExpanded, onToggleExpanded }) {
  switch (file.type) {
    case `image`:
      return (
        <ImageAttachment name={file.name} data={file.source.data} mediaType={file.source.media_type} />
      );
    case `text`:
      return (
        <FileAttachment
          name={file.name}
          content={file.content}
          index={index}
          isExpanded={isExpanded}
          onToggleExpanded={onToggleExpanded}
        />
      );
    case `pdf`:
    case `path`:
      return <AttachmentLabel name={file.name} type={file.type} />;
    case `omitted`: {
      let storedFile = file.storedFile;
      if (storedFile == null) return <AttachmentLabel name={file.name} type={file.originalType} />;
      switch (file.originalType) {
        case `image`:
          return (
            <ImageAttachment
              name={file.name}
              data=""
              mediaType={storedFile.mime}
              chatImage={storedFile.request}
            />
          );
        case `text`:
          return (
            <FileAttachment
              name={file.name}
              stored={storedFile.request}
              index={index}
              isExpanded={isExpanded}
              onToggleExpanded={onToggleExpanded}
            />
          );
        case `pdf`:
        case `path`:
          return <AttachmentLabel name={file.name} type={file.originalType} />;
        default: {
          let originalType = file.originalType;
          throw Error(`Unknown attachment ${originalType}`);
        }
      }
    }
    default:
      throw Error(`Unknown attachment ${file}`);
  }
}

function ImageAttachment({ name, data, mediaType, chatImage }) {
  return (
    <div className="flex flex-col gap-1">
      <span className="text-3xs text-foreground/50 truncate">{name}</span>
      <ChatImage
        data={data}
        mediaType={mediaType}
        chatImage={chatImage}
        alt={name}
        className="max-w-full rounded border border-zinc-200 dark:border-zinc-700/50"
      />
    </div>
  );
}

function FileAttachment({ name, content, stored, index, isExpanded, onToggleExpanded }) {
  let context = React.useContext(WorkspaceContext),
    [state, setState] = React.useState(content),
    [state2, setState2] = React.useState(false),
    value = content ?? state,
    value2 = isExpanded && value == null && !state2;
  React.useEffect(() => {
    if (!value2 || stored == null || context == null) return;
    let value4 = false;
    context.loadMessageData(stored).then(
      (result) => {
        value4 || (result == null ? setState2(true) : setState(result));
      },
      (result) => {
        value4 || (Mu(result), setState2(true));
      },
    );
    return () => {
      value4 = true;
    };
  }, [value2, stored, context]);
  let handleClick = () => onToggleExpanded(index),
    value3;
  value3 =
    value ??
    (state2 || stored == null ? (
      <FormattedMessage id="agent.attachments.fileUnavailable" defaultMessage="File unavailable" />
    ) : (
      <LoaderCircleIcon className="h-3 w-3 animate-spin" />
    ));
  return (
    <div className="flex flex-col gap-1">
      <button
        type="button"
        onClick={handleClick}
        className="flex items-center gap-1 text-3xs text-foreground/50 hover:text-foreground/70 transition-colors"
      >
        <FileIcon className="w-3 h-3 flex-shrink-0" />
        <span className="truncate">{name}</span>
        <ChevronsUpDownIcon className="w-2.5 h-2.5 ml-auto flex-shrink-0" />
      </button>
      {isExpanded && (
        <pre className="font-mono text-3xs text-foreground/60 whitespace-pre-wrap break-all overflow-x-auto max-h-40 overflow-y-auto mt-0.5 p-1.5 bg-zinc-200/50 dark:bg-zinc-800/50 rounded">
          {value3}
        </pre>
      )}
    </div>
  );
}

function AttachmentLabel({ name, type }) {
  let value;
  switch (type) {
    case `image`:
      value = <ImageIcon className="w-3 h-3 flex-shrink-0" />;
      break;
    case `text`:
    case `path`:
      value = <FileIcon className="w-3 h-3 flex-shrink-0" />;
      break;
    case `pdf`:
      value = <FileTextIcon className="w-3 h-3 flex-shrink-0" />;
      break;
    default:
      throw Error(`Unknown attachment ${type}`);
  }
  return (
    <div className="flex items-center gap-1 text-3xs text-foreground/50">
      {value}
      <span className="truncate">{name}</span>
    </div>
  );
}

export { Attachments };
