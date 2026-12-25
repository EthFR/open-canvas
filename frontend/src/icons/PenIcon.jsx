import {
  PenToolIcon,
  ScissorsIcon,
  SquareCheckIcon,
  ZoomInIcon,
  classNames,
  jsxRuntime,
} from "../runtime.js";

function PenIcon({ className, children, ...rest }) {
  return (
    <svg
      role="presentation"
      viewBox="0 0 24 24"
      width={24}
      height={24}
      fill="none"
      stroke="currentColor"
      strokeLinecap="round"
      strokeLinejoin="round"
      {...rest}
      className={classNames(`pen-icon`, className)}
    >
      {children}
    </svg>
  );
}

function PenGlyph1(value) {
  return (
    <PenIcon {...value}>
      <path d="M3 18V10.5C3 8.51088 3.79018 6.60322 5.1967 5.1967C6.60322 3.79018 8.51088 3 10.5 3H18" />
    </PenIcon>
  );
}

function PenGlyph2(value) {
  return (
    <PenIcon {...value}>
      <path d="M6 3H13.5C15.4891 3 17.3968 3.79018 18.8033 5.1967C20.2098 6.60322 21 8.51088 21 10.5V18" />
    </PenIcon>
  );
}

function PenGlyph3(value) {
  return (
    <PenIcon {...value}>
      <path d="M21 6V13.5C21 15.4891 20.2098 17.3968 18.8033 18.8033C17.3968 20.2098 15.4891 21 13.5 21H6" />
    </PenIcon>
  );
}

function PenGlyph4(value) {
  return (
    <PenIcon {...value}>
      <path d="M18 21H10.5C8.51088 21 6.60322 20.2098 5.1967 18.8033C3.79018 17.3968 3 15.4891 3 13.5V6" />
    </PenIcon>
  );
}

function PenGlyph5(value) {
  return (
    <PenIcon {...value}>
      <path d="M14 21H15" />
      <path d="M21 14V15" />
      <path d="M21 19C21 19.5304 20.7893 20.0391 20.4142 20.4142C20.0391 20.7893 19.5304 21 19 21" />
      <path d="M21 9V10" />
      <path d="M3 14V15" />
      <path d="M3 5C3 4.46957 3.21071 3.96086 3.58579 3.58579C3.96086 3.21071 4.46957 3 5 3H19C19.5304 3 20.0391 3.21071 20.4142 3.58579C20.7893 3.96086 21 4.46957 21 5" />
      <path d="M3 9V10" />
      <path d="M5 21C4.46957 21 3.96086 20.7893 3.58579 20.4142C3.21071 20.0391 3 19.5304 3 19" />
      <path d="M9 21H10" />
    </PenIcon>
  );
}

function PenGlyph6(value) {
  return (
    <PenIcon {...value}>
      <path d="M3 14L3 15" />
      <path d="M10 21L9 21" />
      <path d="M5 21C4.46957 21 3.96086 20.7893 3.58579 20.4142C3.21071 20.0391 3 19.5304 3 19" />
      <path d="M15 21L14 21" />
      <path d="M10 3L9 3" />
      <path d="M19 3C19.5304 3 20.0391 3.21071 20.4142 3.58579C20.7893 3.96086 21 4.46957 21 5L21 19C21 19.5304 20.7893 20.0391 20.4142 20.4142C20.0391 20.7893 19.5304 21 19 21" />
      <path d="M15 3L14 3" />
      <path d="M3 5C3 4.46957 3.21071 3.96086 3.58579 3.58579C3.96086 3.21071 4.46957 3 5 3" />
      <path d="M3 9L3 10" />
    </PenIcon>
  );
}

function PenGlyph7(value) {
  return (
    <PenIcon {...value}>
      <path d="M10 3L9 3" />
      <path d="M3 10L3 9" />
      <path d="M3 5C3 4.46957 3.21071 3.96086 3.58579 3.58579C3.96086 3.21071 4.46957 3 5 3" />
      <path d="M3 15L3 14" />
      <path d="M21 10L21 9" />
      <path d="M21 19C21 19.5304 20.7893 20.0391 20.4142 20.4142C20.0391 20.7893 19.5304 21 19 21L5 21C4.46957 21 3.96086 20.7893 3.58579 20.4142C3.21071 20.0391 3 19.5304 3 19" />
      <path d="M21 15L21 14" />
      <path d="M19 3C19.5304 3 20.0391 3.21071 20.4142 3.58579C20.7893 3.96086 21 4.46957 21 5" />
      <path d="M15 3L14 3" />
    </PenIcon>
  );
}

function PenGlyph8(value) {
  return (
    <PenIcon {...value}>
      <path d="M21 10L21 9" />
      <path d="M14 3L15 3" />
      <path d="M19 3C19.5304 3 20.0391 3.21071 20.4142 3.58579C20.7893 3.96086 21 4.46957 21 5" />
      <path d="M9 3L10 3" />
      <path d="M14 21L15 21" />
      <path d="M5 21C4.46957 21 3.96086 20.7893 3.58579 20.4142C3.21071 20.0391 3 19.5304 3 19L3 5C3 4.46957 3.21071 3.96086 3.58579 3.58579C3.96086 3.21071 4.46957 3 5 3" />
      <path d="M9 21L10 21" />
      <path d="M21 19C21 19.5304 20.7893 20.0391 20.4142 20.4142C20.0391 20.7893 19.5304 21 19 21" />
      <path d="M21 15L21 14" />
    </PenIcon>
  );
}

function PenGlyph9(value) {
  return (
    <PenIcon {...value}>
      <path d="M2 21L2 3" />
      <path d="M22 21L22 3" />
      <path d="M6 19.1998L12 4.7998L18 19.1998" />
      <path d="M8.00003 14.3984H16" />
    </PenIcon>
  );
}

function PenGlyph10(value) {
  return (
    <PenIcon {...value}>
      <path d="M21 2L3 2" />
      <path d="M21 22L3 22" />
      <path d="M6 19.1998L12 4.7998L18 19.1998" />
      <path d="M8.00003 14.3984H16" />
    </PenIcon>
  );
}

function PenGlyph11(value) {
  return (
    <PenIcon {...value}>
      <path d="M12 22V16" />
      <path d="M12 8V2" />
      <path d="M22 12H2" />
      <path d="M15 19L12 16L9 19" />
      <path d="M15 5L12 8L9 5" />
    </PenIcon>
  );
}

function PenGlyph12(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M2.66675 4.66675V2.66675H13.3334V4.66675" />
      <path d="M6 13.3333H10" />
      <path d="M8 2.66675V13.3334" />
    </PenIcon>
  );
}

function PenGlyph13(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M2 11H13" />
      <path d="M3 5H14" />
      <path d="M12 2L10 14" />
      <path d="M6 2L4 14" />
    </PenIcon>
  );
}

function PenGlyph14(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M8 2L11.6 6.8C12.9436 8.59154 12.7654 11.0985 11.1819 12.682C9.42461 14.4393 6.57539 14.4393 4.81805 12.682C3.23456 11.0985 3.0564 8.59154 4.40004 6.8L8 2Z" />
    </PenIcon>
  );
}

function PenGlyph15(value) {
  return (
    <SquareCheckIcon
      role="presentation"
      width={16}
      height={16}
      fill="none"
      stroke="currentColor"
      strokeLinecap="round"
      strokeLinejoin="round"
      {...value}
    />
  );
}

function PenGlyph16(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <rect x="2" y="6" width="8" height="8" />
      <path d="M6 4V2H14V10H12" />
    </PenIcon>
  );
}

function PenGlyph17(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M13 8L3 8" />
      <path d="M9.49995 11.5L13 8L9.5 4.5" />
    </PenIcon>
  );
}

function PenGlyph18(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M5 14H2V11L12 1L15 4L5 14Z" />
      <path d="M13 6L10 3" />
    </PenIcon>
  );
}

function PenGlyph19(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M2 5H3.33333H14" />
      <path d="M4.5 5L4.86073 2.8356C4.9411 2.35341 5.35829 2 5.84713 2H10.1529C10.6417 2 11.0589 2.35341 11.1393 2.8356L11.5 5" />
      <path d="M3.5 5L4.40116 13.1104C4.45743 13.6169 4.88549 14 5.39504 14H10.605C11.1145 14 11.5426 13.6169 11.5988 13.1104L12.5 5" />
    </PenIcon>
  );
}

var CanvasIcon =
  (arg1) =>
  ({ className, ...rest }) => (
    <svg
      width={16}
      height={16}
      viewBox="0 0 16 16"
      fill="none"
      stroke="currentColor"
      xmlns="http://www.w3.org/2000/svg"
      role="presentation"
      {...rest}
      className={classNames(`pen-icon`, className)}
    >
      {arg1}
    </svg>
  );
function PenGlyph21({ size = 16, ...rest }) {
  return <PenToolIcon size={size} {...rest} />;
}

function PenGlyph22({ size = 16, ...rest }) {
  return <ScissorsIcon size={size} {...rest} />;
}

function PenGlyph23({ size = 16, ...rest }) {
  return <ZoomInIcon size={size} {...rest} />;
}

var PenGlyph24 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M2.5 2.5L5.8 12.5L7.4 7.4L12.5 5.8L2.5 2.5Z" strokeLinecap="round" strokeLinejoin="round" />
    <circle cx="11.5" cy="11.5" r="2" />
  </jsxRuntime.Fragment>,
);
var PenGlyph25 = CanvasIcon(
  <path d="M2.5 2.5L6.5 14.5L8.5 8.5L14.5 6.5L2.5 2.5Z" strokeLinecap="round" strokeLinejoin="round" />,
);
var RectangleIcon = CanvasIcon(
  <rect x="2" y="2" width="12" height="12" strokeLinecap="round" strokeLinejoin="round" />,
);
var TriangleIcon = CanvasIcon(
  <path d="M8 2L14.5 13.5H1.5L8 2Z" strokeLinecap="round" strokeLinejoin="round" />,
);
var PenGlyph28 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M2.66667 4.66675V2.66675H13.3333V4.66675" strokeLinejoin="round" />
    <path d="M6 13.3333H10" strokeLinejoin="round" />
    <path d="M8 2.66675V13.3334" strokeLinejoin="round" />
  </jsxRuntime.Fragment>,
);
var PenGlyph29 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M4 2L4 14" strokeLinejoin="round" />
    <path d="M12 2L12 14" strokeLinejoin="round" />
    <path d="M14 4L2 4" strokeLinejoin="round" />
    <path d="M14 12L2 12" strokeLinejoin="round" />
  </jsxRuntime.Fragment>,
);
var PenGlyph30 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M10 14L10 10L14 10" strokeLinecap="round" strokeLinejoin="round" />
    <path d="M2 2H14V10L10 14H2V2Z" strokeLinecap="round" strokeLinejoin="round" />
    <path d="M11 5H4" strokeLinejoin="round" />
    <path d="M8 8H4" strokeLinejoin="round" />
  </jsxRuntime.Fragment>,
);
var PenGlyph31 = CanvasIcon(
  <path
    d="M10.8022 2.5H10.905C11.493 2.5 11.9541 3.00492 11.9009 3.59054L11.5 8L12.5082 5.98355C12.7694 5.46129 13.4291 5.28608 13.915 5.60997C14.264 5.84267 14.4241 6.27328 14.3118 6.67749L13.1625 10.8149C12.4755 13.2883 10.2235 15 7.6564 15C5.42741 15 3.40183 13.704 2.46776 11.6801L1.32333 9.20055C1.12906 8.77963 1.21777 8.28223 1.54558 7.95442C2.03934 7.46066 2.86137 7.54206 3.24871 8.12306L4.5 10L3.65096 3.63216C3.57102 3.03268 4.03739 2.5 4.64218 2.5H4.69783C5.16653 2.5 5.57234 2.82553 5.67402 3.28307L6.5 7L6.92359 1.91695C6.96678 1.39866 7.40004 1 7.92013 1H8C8.55228 1 9 1.44772 9 2V7L9.82598 3.28307C9.92766 2.82553 10.3335 2.5 10.8022 2.5Z"
    strokeLinejoin="round"
  />,
);
var PenGlyph32 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M8 1L15 8L8 15L1 8L8 1Z" strokeLinejoin="round" />
    <path d="M5 5L11 11" strokeLinecap="square" strokeLinejoin="round" />
    <path d="M11 5L5 11" strokeLinecap="square" strokeLinejoin="round" />
  </jsxRuntime.Fragment>,
);
jsxRuntime.Fragment;
var PenGlyph33 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M1 3H15V13H1V3Z" strokeLinejoin="round" />
    <path d="M11.5 5.5H10.5" />
    <path d="M10 8H9" />
    <path d="M13 8H12" />
    <path d="M8.5 5.5H7.5" />
    <path d="M7 8H6" />
    <path d="M4 8H3" />
    <path d="M5.5 5.5H4.5" />
    <path d="M11 10.5H5" />
  </jsxRuntime.Fragment>,
);
var PenGlyph34 = CanvasIcon(
  <rect x="2" y="2" width="12" height="12" rx="6" strokeLinecap="round" strokeLinejoin="round" />,
);
var PenGlyph35 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M4 14L11 6L14 9" />
    <circle cx="5.5" cy="6.5" r="1.5" strokeLinejoin="round" />
    <rect x="2" y="2" width="12" height="12" strokeLinecap="round" strokeLinejoin="round" />
  </jsxRuntime.Fragment>,
);
var PenGlyph36 = CanvasIcon(
  <path
    d="M6.1857 2.26318C6.80892 0.578942 9.19108 0.578941 9.8143 2.26317L10.565 4.29202C10.761 4.82153 11.1785 5.23902 11.708 5.43496L13.7368 6.1857C15.4211 6.80892 15.4211 9.19108 13.7368 9.8143L11.708 10.565C11.1785 10.761 10.761 11.1785 10.565 11.708L9.8143 13.7368C9.19108 15.4211 6.80892 15.4211 6.1857 13.7368L5.43496 11.708C5.23902 11.1785 4.82153 10.761 4.29202 10.565L2.26318 9.8143C0.578942 9.19108 0.578941 6.80892 2.26317 6.1857L4.29202 5.43496C4.82153 5.23902 5.23902 4.82153 5.43496 4.29202L6.1857 2.26318Z"
    strokeLinecap="round"
    strokeLinejoin="round"
  />,
);
var PenGlyph37 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M5 3H2" strokeLinejoin="round" />
    <path d="M9 8H2" strokeLinejoin="round" />
    <path d="M7 13H2" strokeLinejoin="round" />
    <path d="M5 5V1" strokeLinejoin="round" />
    <path d="M11 10V6" strokeLinejoin="round" />
    <path d="M7 15V11" strokeLinejoin="round" />
    <path d="M14 3L7 3" strokeLinejoin="round" />
    <path d="M14 8L11 8" strokeLinejoin="round" />
    <path d="M14 13L9 13" strokeLinejoin="round" />
  </jsxRuntime.Fragment>,
);
var PenGlyph38 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M10 10L14 14" strokeLinejoin="round" />
    <path d="M10 6L14 2" strokeLinejoin="round" />
    <path d="M13.9974 10.667V14.0003H10.6641" />
    <path d="M13.9974 5.33333V2H10.6641" />
    <path d="M2 10.667V14.0003H5.33333" />
    <path d="M2 14L6 10" strokeLinejoin="round" />
    <path d="M2 5.33333V2H5.33333" />
    <path d="M6 6L2 2" strokeLinejoin="round" />
  </jsxRuntime.Fragment>,
);
var PenGlyph39 = CanvasIcon(
  <jsxRuntime.Fragment>
    <rect x="2" y="2" width="12" height="12" strokeLinecap="round" strokeLinejoin="round" />
    <rect x="4" y="4" width="8" height="8" fill="currentColor" stroke="none" />
  </jsxRuntime.Fragment>,
);
var PenGlyph40 = CanvasIcon(
  <jsxRuntime.Fragment>
    <rect x="2" y="2" width="12" height="12" strokeLinecap="round" strokeLinejoin="round" />
    <path d="M4 9L9 4" />
    <path d="M7 12L12 7" />
    <path d="M10 12L12 10" />
    <path d="M4 6L6 4" />
    <path d="M4 12L12 4" />
  </jsxRuntime.Fragment>,
);
var PenGlyph41 = CanvasIcon(
  <jsxRuntime.Fragment>
    <path d="M4 14L11 6L14 9" />
    <circle cx="5.5" cy="6.5" r="1.5" strokeLinejoin="round" />
    <rect x="2" y="2" width="12" height="12" strokeLinecap="round" strokeLinejoin="round" />
  </jsxRuntime.Fragment>,
);
var PenGlyph42 = CanvasIcon(
  <jsxRuntime.Fragment>
    <rect x="2" y="2" width="12" height="12" strokeLinecap="round" strokeLinejoin="round" />
    <path
      d="M4 10C5 8 6 8 8 9C10 10 11 10 12 6"
      fill="none"
      strokeLinecap="round"
      strokeLinejoin="round"
    />
  </jsxRuntime.Fragment>,
);
var PenGlyph43 = ({ className, ...rest }) => (
  <svg
    width={16}
    height={16}
    viewBox="0 0 18 26"
    fill="none"
    stroke="currentColor"
    xmlns="http://www.w3.org/2000/svg"
    role="presentation"
    {...rest}
    className={classNames(`pen-icon`, className)}
  >
    <path d="M1 5C1 2.79086 2.79086 1 5 1H9V9H5C2.79086 9 1 7.20914 1 5V5Z" />
    <path d="M17 5C17 2.79086 15.2091 1 13 1H9V9H13C15.2091 9 17 7.20914 17 5V5Z" />
    <path d="M17 13C17 10.7909 15.2091 9 13 9V9C10.7909 9 9 10.7909 9 13V13C9 15.2091 10.7909 17 13 17V17C15.2091 17 17 15.2091 17 13V13Z" />
    <path d="M1 13C1 10.7909 2.79086 9 5 9H9V17H5C2.79086 17 1 15.2091 1 13V13Z" />
    <path d="M1 21C1 18.7909 2.79086 17 5 17H9V21C9 23.2091 7.20914 25 5 25V25C2.79086 25 1 23.2091 1 21V21Z" />
  </svg>
);
function PenGlyph44(value) {
  return (
    <PenIcon {...value}>
      <path d="M18.7989 10.6126C19.58 11.3936 20.8463 11.3936 21.6273 10.6126C22.4084 9.83153 22.4084 8.5652 21.6273 7.78415C20.8463 7.0031 19.58 7.0031 18.7989 7.78415C18.0179 8.5652 18.0179 9.83153 18.7989 10.6126Z" />
      <path d="M18 9.19835L5.99998 9.19838" />
      <path d="M18.0001 17.5C18.0001 17.5 17.0001 9.50006 12 9.50004C6.99995 9.50003 6.00003 17.5 6.00003 17.5" />
      <path d="M2.41416 10.6126C3.1952 11.3936 4.46153 11.3936 5.24258 10.6126C6.02363 9.83153 6.02363 8.5652 5.24258 7.78415C4.46153 7.0031 3.1952 7.0031 2.41416 7.78415C1.63311 8.5652 1.63311 9.83153 2.41416 10.6126Z" />
    </PenIcon>
  );
}

function PenGlyph45(value) {
  return (
    <PenIcon {...value}>
      <path d="M17.4142 6.24264C18.1952 7.02369 19.4615 7.02369 20.2426 6.24264C21.0236 5.46159 21.0236 4.19526 20.2426 3.41421C19.4615 2.63316 18.1952 2.63316 17.4142 3.41421C16.6331 4.19526 16.6331 5.46159 17.4142 6.24264Z" />
      <path d="M17 6L11.9999 9.19843L5.99992 9.19844" />
      <path d="M18.0001 17.5C18.0001 17.5 17.0001 9.50006 12 9.50004C6.99995 9.50003 6.00003 17.5 6.00003 17.5" />
      <path d="M2.41416 10.6126C3.1952 11.3936 4.46153 11.3936 5.24258 10.6126C6.02363 9.83153 6.02363 8.5652 5.24258 7.78415C4.46153 7.0031 3.1952 7.0031 2.41416 7.78415C1.63311 8.5652 1.63311 9.83153 2.41416 10.6126Z" />
    </PenIcon>
  );
}

var PenGlyph46 = (
  <jsxRuntime.Fragment>
    <path d="M6.28571 2H2.71429C2.3198 2 2 2.29848 2 2.66667V13.3333C2 13.7015 2.3198 14 2.71429 14H6.28571C6.6802 14 7 13.7015 7 13.3333V2.66667C7 2.29848 6.6802 2 6.28571 2Z" />
    <path d="M13.2857 2H9.71429C9.3198 2 9 2.3198 9 2.71429V6.28571C9 6.6802 9.3198 7 9.71429 7H13.2857C13.6802 7 14 6.6802 14 6.28571V2.71429C14 2.3198 13.6802 2 13.2857 2Z" />
  </jsxRuntime.Fragment>
);
function PenGlyph47(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      {PenGlyph46}
      <path d="M11.5 9.5V13.5" />
      <path d="M9.5 11.5H13.5" />
    </PenIcon>
  );
}

function PenGlyph48(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      {PenGlyph46}
      <path d="M14 10L10.5625 13.5L9 11.9091" />
    </PenIcon>
  );
}

function PenGlyph49(value) {
  return (
    <PenIcon {...value}>
      <rect x="10.5" y="10.5" width="10.5" height="10.5" rx="2" />
      <path d="M4.5 13.5V7.5A3 3 0 0 1 7.5 4.5H13.5" />
      <path d="M10.5 1.5L13.5 4.5L10.5 7.5" />
    </PenIcon>
  );
}

function PenGlyph50(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M2.5 1.5V14.5" />
      <rect x="4" y="3" width="9" height="4" rx="1" fill="currentColor" stroke="none" />
      <rect x="4" y="9" width="5" height="4" rx="1" fill="currentColor" stroke="none" />
    </PenIcon>
  );
}

function PenGlyph51(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M7.5 1.5V14.5" />
      <rect x="2" y="3" width="11" height="4" rx="1" fill="currentColor" stroke="none" />
      <rect x="5" y="9" width="5" height="4" rx="1" fill="currentColor" stroke="none" />
    </PenIcon>
  );
}

function PenGlyph52(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M13.5 1.5V14.5" />
      <rect x="3" y="3" width="9" height="4" rx="1" fill="currentColor" stroke="none" />
      <rect x="7" y="9" width="5" height="4" rx="1" fill="currentColor" stroke="none" />
    </PenIcon>
  );
}

function PenGlyph53(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M1.5 2.5H14.5" />
      <rect x="3" y="4" width="4" height="9" rx="1" fill="currentColor" stroke="none" />
      <rect x="9" y="4" width="4" height="5" rx="1" fill="currentColor" stroke="none" />
    </PenIcon>
  );
}

function PenGlyph54(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M1.5 7.5H14.5" />
      <rect x="3" y="2" width="4" height="11" rx="1" fill="currentColor" stroke="none" />
      <rect x="9" y="5" width="4" height="5" rx="1" fill="currentColor" stroke="none" />
    </PenIcon>
  );
}

function PenGlyph55(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M1.5 13.5H14.5" />
      <rect x="3" y="3" width="4" height="9" rx="1" fill="currentColor" stroke="none" />
      <rect x="9" y="7" width="4" height="5" rx="1" fill="currentColor" stroke="none" />
    </PenIcon>
  );
}

function PenGlyph56(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <circle cx="7.5" cy="7.5" r="5.5" />
      <path d="M7.5 7.5H13" />
      <circle cx="13" cy="7.5" r="1.75" fill="currentColor" stroke="none" />
    </PenIcon>
  );
}

function PenGlyph57(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M7.5 7.5V2A5.5 5.5 0 1 1 2 7.5Z" fill="currentColor" fillOpacity="0.3" />
    </PenIcon>
  );
}

function PenGlyph58(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <circle cx="7.5" cy="7.5" r="5.5" />
      <circle cx="7.5" cy="7.5" r="2.5" />
    </PenIcon>
  );
}

function PenGlyph59(value) {
  return (
    <PenIcon {...value}>
      <path d="M1 20L6.5 4L12 20" />
      <path d="M3.06 14H9.94" />
      <path d="M14.5 20L18.25 9.5L22 20" />
      <path d="M15.75 16.5H20.75" />
    </PenIcon>
  );
}

function PenGlyph60(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <rect x="2.5" y="2.5" width="11" height="11" rx="2.5" />
      <path
        d="M12.77 3.23A2.5 2.5 0 0 1 13.5 5V11A2.5 2.5 0 0 1 11 13.5H5A2.5 2.5 0 0 1 3.23 12.77Z"
        fill="currentColor"
        fillOpacity="0.3"
        stroke="none"
      />
      <path d="M12.8 3.2L3.2 12.8" />
    </PenIcon>
  );
}

function PenGlyph61(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <circle cx="8" cy="8" r="2.5" fill="currentColor" stroke="none" />
      <circle cx="8" cy="8" r="5.5" strokeDasharray="1.5 1.5" />
    </PenIcon>
  );
}

function PenGlyph62(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <rect x="2.5" y="2.5" width="9" height="9" rx="2" />
      <path d="M13.5 5.5V11.5A2 2 0 0 1 11.5 13.5H5.5" />
    </PenIcon>
  );
}

function PenGlyph63(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <rect x="2.5" y="2.5" width="11" height="11" rx="2.5" />
      <path d="M5 10.5V7A2 2 0 0 1 7 5H10.5" />
    </PenIcon>
  );
}

function PenGlyph64(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <rect x="2.5" y="2.5" width="11" height="11" rx="2.5" />
      <circle cx="8" cy="8" r="1.5" fill="currentColor" stroke="none" />
      <circle cx="8" cy="8" r="3.5" strokeDasharray="1.4 1.35" />
    </PenIcon>
  );
}

function PenGlyph65(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <rect x="2.5" y="2.5" width="11" height="11" rx="4" />
      <path d="M5 8.5C5 6.5 6.5 5 8.5 5" />
    </PenIcon>
  );
}

function PenGlyph66(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <rect x="1.5" y="1.5" width="5" height="5" rx="1" />
      <rect x="9.5" y="2.5" width="5" height="5" rx="1" />
      <rect x="2.5" y="9.5" width="5" height="5" rx="1" />
    </PenIcon>
  );
}

function PenGlyph67(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M2.5 1.5H12.5" />
      <path d="M7.5 4.5V14.5" />
      <path d="M3.5 10.5L7.5 14.5L11.5 10.5" />
    </PenIcon>
  );
}

function PenGlyph68(value) {
  return (
    <PenIcon viewBox="0 0 16 16" width={16} height={16} {...value}>
      <path d="M1.5 2.5V12.5" />
      <path d="M4.5 7.5H14.5" />
      <path d="M10.5 3.5L14.5 7.5L10.5 11.5" />
    </PenIcon>
  );
}

export {
  PenGlyph1,
  PenGlyph10,
  PenGlyph11,
  PenGlyph12,
  PenGlyph13,
  PenGlyph14,
  PenGlyph15,
  PenGlyph16,
  PenGlyph17,
  PenGlyph18,
  PenGlyph19,
  PenGlyph2,
  PenGlyph21,
  PenGlyph22,
  PenGlyph23,
  PenGlyph24,
  PenGlyph25,
  PenGlyph28,
  PenGlyph29,
  PenGlyph3,
  PenGlyph30,
  PenGlyph31,
  PenGlyph32,
  PenGlyph33,
  PenGlyph34,
  PenGlyph35,
  PenGlyph36,
  PenGlyph37,
  PenGlyph38,
  PenGlyph39,
  PenGlyph4,
  PenGlyph40,
  PenGlyph41,
  PenGlyph42,
  PenGlyph43,
  PenGlyph44,
  PenGlyph45,
  PenGlyph47,
  PenGlyph48,
  PenGlyph49,
  PenGlyph5,
  PenGlyph50,
  PenGlyph51,
  PenGlyph52,
  PenGlyph53,
  PenGlyph54,
  PenGlyph55,
  PenGlyph56,
  PenGlyph57,
  PenGlyph58,
  PenGlyph59,
  PenGlyph6,
  PenGlyph60,
  PenGlyph61,
  PenGlyph62,
  PenGlyph63,
  PenGlyph64,
  PenGlyph65,
  PenGlyph66,
  PenGlyph67,
  PenGlyph68,
  PenGlyph7,
  PenGlyph8,
  PenGlyph9,
  RectangleIcon,
  TriangleIcon,
};
