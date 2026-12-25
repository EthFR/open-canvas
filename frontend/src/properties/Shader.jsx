import {
  AlignmentButton,
  FS,
  Fkn,
  JPn,
  NEn,
  PropertyGroup,
  PropertyRow,
  ScriptProperties,
  ShaderEditor,
  T6,
  XIcon,
  _U,
  gU,
  rw,
  t7,
  useIntl,
  useProperty,
  useSceneManager,
  v6,
} from "../runtime.js";

function ShaderEditPanel({ title, children }) {
  let sceneManager = useSceneManager(),
    intl = useIntl();
  return (
    <PropertyGroup>
      <PropertyRow title={title ?? intl.formatMessage(JPn)}>
        <AlignmentButton
          icon={XIcon}
          tooltip={intl.formatMessage({
            id: `properties.shaderEdit.done`,
            defaultMessage: `Done`,
          })}
          shortcut="Esc"
          onClick={() => {
            let state = sceneManager.stateManager.state;
            state instanceof FS && state.setShaderEditBinding(void 0);
          }}
        />
      </PropertyRow>
      {children}
    </PropertyGroup>
  );
}

function ShaderProperty({ property, index }) {
  let sceneManager = useSceneManager(),
    [value, value2] = useProperty(property === `fills` ? gU : NEn);
  if (value === rw) return <ShaderEditPanel />;
  let value3 = value.value[index],
    value4 = value.resolved[index];
  return value3 == null || value4 == null || value4.type !== T6.Shader ? (
    <ShaderEditPanel />
  ) : (
    <ShaderEditPanel title={t7(value4.url)}>
      <ShaderEditor
        shader={{
          value: value3,
          resolved: value4,
        }}
        property={property}
        onChange={(event, arg2) => {
          let items = [...value.value];
          items[index] = {
            ...value3,
            ...event,
          };
          value2(items, arg2);
        }}
        onUseAsEffect={property === `fills` ? () => Fkn(sceneManager, index) : void 0}
      />
    </ShaderEditPanel>
  );
}

function ShaderValue({ index }) {
  let [value, value2] = useProperty(_U);
  if (value === rw) return <ShaderEditPanel />;
  let value3 = value.value[index],
    value4 = value.resolved[index];
  return value3 == null || value4 == null || value4.type !== v6.Shader ? (
    <ShaderEditPanel />
  ) : (
    <ShaderEditPanel title={t7(value4.url)}>
      <ShaderEditor
        shader={{
          value: value3,
          resolved: value4,
        }}
        property="effects"
        onChange={(event, arg2) => {
          let items = [...value.value];
          items[index] = {
            ...value3,
            ...event,
          };
          value2(items, arg2);
        }}
      />
    </ShaderEditPanel>
  );
}

var QPn = {
  name: `ShaderEdit`,
  useAvailable() {
    return true;
  },
  Panel: ScriptProperties,
};

export { QPn, ShaderProperty, ShaderValue };
