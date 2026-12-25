import {
  BH,
  F3t,
  FormattedMessage,
  Ib,
  LH,
  Logger,
  Mu,
  P3t,
  PropertyButton,
  PropertyGroup,
  PropertyRow,
  PropertySection,
  PropertySelect,
  Qj,
  React,
  defineMessages,
  iEn,
  useIntl,
  useSceneManager,
} from "../runtime.js";

var exportSectionLogger = new Logger(`editor:ExportSection`);
var qU = defineMessages({
  high: {
    id: `properties.export.qualityHigh`,
    defaultMessage: `High`,
    description: `Image export quality`,
  },
  medium: {
    id: `properties.export.qualityMedium`,
    defaultMessage: `Medium`,
    description: `Image export quality`,
  },
  low: {
    id: `properties.export.qualityLow`,
    defaultMessage: `Low`,
    description: `Image export quality`,
  },
  lossless: {
    id: `properties.export.qualityLossless`,
    defaultMessage: `Lossless`,
    description: `Image export quality`,
  },
});
var JU = {
  [Ib.PNG]: {
    localStorageKey: `png`,
    scale: [
      {
        label: `1x`,
        value: 1,
      },
      {
        label: `2x`,
        value: 2,
      },
      {
        label: `3x`,
        value: 3,
      },
    ],
  },
  [Ib.JPEG]: {
    localStorageKey: `jpeg`,
    scale: [
      {
        label: `1x`,
        value: 1,
      },
      {
        label: `2x`,
        value: 2,
      },
      {
        label: `3x`,
        value: 3,
      },
    ],
    quality: [
      {
        label: qU.high,
        value: 95,
      },
      {
        label: qU.medium,
        value: 75,
      },
      {
        label: qU.low,
        value: 50,
      },
    ],
  },
  [Ib.WEBP]: {
    localStorageKey: `webp`,
    scale: [
      {
        label: `1x`,
        value: 1,
      },
      {
        label: `2x`,
        value: 2,
      },
      {
        label: `3x`,
        value: 3,
      },
    ],
    quality: [
      {
        label: qU.lossless,
        value: 100,
      },
      {
        label: qU.medium,
        value: 75,
      },
      {
        label: qU.low,
        value: 50,
      },
    ],
  },
  [Ib.PDF]: {
    localStorageKey: `pdf`,
  },
  [Ib.SVG]: {
    localStorageKey: `svg`,
  },
};
var tkn = [
  {
    label: `1x`,
    value: 1,
  },
];
var nkn = [
  {
    value: Ib.PNG,
    label: `PNG`,
  },
  {
    value: Ib.JPEG,
    label: `JPEG`,
  },
  {
    value: Ib.WEBP,
    label: `WEBP`,
  },
  {
    value: Ib.PDF,
    label: `PDF`,
  },
  {
    value: Ib.SVG,
    label: `SVG`,
  },
];
function rkn(arg1) {
  for (let [value, value2] of Object.entries(JU))
    if (value2.localStorageKey === arg1) return Number(value);
  return Ib.PNG;
}

var ikn = `export-scale`;
var akn = `export-type`;
var okn = `export-quality`;
function ExportSection() {
  let intl = useIntl(),
    result = BH(),
    sceneManager = useSceneManager(),
    [state, setState] = React.useState(() => {
      let result2 = Number(localStorage.getItem(ikn)),
        result3 = rkn(localStorage.getItem(akn) ?? ``),
        result4 = Number(localStorage.getItem(okn)),
        value2 = JU[result3],
        value3 = value2.quality?.some((arg1) => arg1.value === result4)
          ? result4
          : value2.quality?.[0]?.value;
      return {
        exportType: result3,
        scale:
          (value2.scale?.some((arg1) => arg1.value === result2) ? result2 : value2.scale?.[0]?.value) ??
          1,
        quality: value3,
      };
    }),
    callback = React.useCallback(async () => {
      try {
        let result2 = Array.from(sceneManager.selectionManager.selectedNodes);
        Qj.info(
          intl.formatMessage(
            {
              id: `properties.export.exporting`,
              defaultMessage: `{count, plural, one {Exporting # layer...} other {Exporting # layers...}}`,
            },
            {
              count: result2.length,
            },
          ),
        );
        F3t(
          await P3t(sceneManager, result2, {
            type: state.exportType,
            scale: state.scale ?? 1,
            quality: state.quality,
          }),
        );
      } catch (error) {
        exportSectionLogger.error(`Export failed`, {
          error,
        });
        Mu(error);
        Qj.error(
          intl.formatMessage({
            id: `properties.export.failed`,
            defaultMessage: `Export to image failed`,
          }),
        );
      }
    }, [intl, sceneManager, state]),
    value = JU[state.exportType];
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.export.title`,
          defaultMessage: `Export`,
        })}
      />
      <PropertySection>
        <PropertySelect
          disabled={!value.scale}
          value={value.scale ? state.scale : 1}
          options={value.scale ?? tkn}
          onChange={(event) => {
            setState((arg1) => ({
              ...arg1,
              scale: event,
            }));
            localStorage.setItem(ikn, String(event));
          }}
        />
        <PropertySelect
          value={state.exportType}
          options={nkn}
          onChange={(event) => {
            let value2 = JU[event],
              value3 = value2.quality?.[0]?.value;
            setState((arg1) => ({
              ...arg1,
              exportType: event,
              quality: value3,
            }));
            localStorage.setItem(akn, value2.localStorageKey);
            localStorage.setItem(`export-quality`, String(value3 ?? ``));
          }}
        />
      </PropertySection>
      {value.quality && (
        <div className="grid grid-cols-[auto_1fr] items-center gap-x-2 gap-y-1.5">
          <span className="text-xxs text-secondary-foreground">
            <FormattedMessage id="properties.export.quality" defaultMessage="Quality" />
          </span>
          <PropertySelect
            value={state.quality}
            options={value.quality.map((item) => ({
              value: item.value,
              label: intl.formatMessage(item.label),
            }))}
            onChange={(event) => {
              setState((arg1) => ({
                ...arg1,
                quality: event,
              }));
              localStorage.setItem(okn, String(event));
            }}
          />
        </div>
      )}
      {state.exportType === Ib.PDF ? (
        <p className="text-xxs text-secondary-foreground">
          <FormattedMessage
            id="properties.export.pdfHint"
            defaultMessage="Layers will be exported as pages in a single PDF. Pages are sorted in the order they were selected."
          />
        </p>
      ) : (
        void 0
      )}
      <PropertyButton onClick={callback} className="w-full">
        <FormattedMessage
          id="properties.export.exportLayers"
          defaultMessage="{count, plural, one {Export layer} other {Export layers (#)}}"
          values={{
            count: result,
          }}
        />
      </PropertyButton>
    </PropertyGroup>
  );
}

var ckn = {
  name: `Export`,
  useAvailable() {
    return LH(iEn) !== `browser`;
  },
  Panel: ExportSection,
};

export { ckn };
