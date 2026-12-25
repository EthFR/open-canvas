import {
  Ex,
  Fw,
  I6,
  Iw,
  Logger,
  Ow,
  Q4,
  T6,
  XHe,
  ZBe,
  _6,
  a6,
  d3,
  f3,
  f6,
  g6,
  kw,
  lVe,
  m3,
  mx,
  o3,
  oUe,
  p6,
  q,
  q2t,
  u6,
  uw,
  v2,
  v6,
  w6,
} from "../runtime.js";

var analyticShadowLogger = new Logger(`pencil-editor:analytic-shadow`);
var Y2t = `
  float2 erf2(float2 x) {
    float2 s = sign(x);
    float2 a = abs(x);
    x = 1.0 + (0.278393 + (0.230389 + 0.078108 * (a * a)) * a) * a;
    x *= x;
    return s - s / (x * x);
  }

  float gaussian(float x) {
    return exp(-(x * x) / (2.0 * blurSigma * blurSigma)) / (2.506628274631 * blurSigma);
  }
`;
var X2t = `
  uniform float4 shadowBox;
  uniform float4 radiiX;
  uniform float4 radiiY;
  uniform float blurSigma;
  uniform half4 premultipliedColor;
  uniform float isInnerShadow;
  uniform float knockOutSilhouette;
  uniform float4 silhouetteBox;
  uniform float pixelsPerUnit;

  ${Y2t}

  ${uw}

  ${q2t}

  half4 shade(float value, float2 p) {
    value = clamp(value, 0.0, 1.0);
    value = mix(value, 1.0 - value, isInnerShadow);
    value = dither(value, 0.5 / (255.0 * float(premultipliedColor.a)));

    if (isInnerShadow + knockOutSilhouette > 0.0) {
      float coverage = roundedRectangleCoverage(p, silhouetteBox, radiiX, radiiY, pixelsPerUnit);
      value *= mix(1.0 - knockOutSilhouette * coverage, coverage, isInnerShadow);
    }

    return premultipliedColor * half(value);
  }
`;
var Z2t = `
  uniform float4 shadowBox;
  uniform float radius;
  uniform float blurSigma;
  uniform half4 premultipliedColor;
  uniform float isInnerShadow;
  uniform float knockOutSilhouette;
  uniform float4 silhouetteBox;
  uniform float pixelsPerUnit;

  ${Y2t}

  ${uw}

  float distanceOutside(float2 p, float4 rectangle) {
    float2 halfSize = (rectangle.zw - rectangle.xy) * 0.5;
    float2 q = abs(p - (rectangle.xy + rectangle.zw) * 0.5) - halfSize + radius;
    return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
  }

  half4 shade(float value, float2 p) {
    value = clamp(value, 0.0, 1.0);
    value = mix(value, 1.0 - value, isInnerShadow);
    value = dither(value, 0.5 / (255.0 * float(premultipliedColor.a)));

    if (isInnerShadow + knockOutSilhouette > 0.0) {
      float coverage = clamp(0.5 - distanceOutside(p, silhouetteBox) * pixelsPerUnit, 0.0, 1.0);
      value *= mix(1.0 - knockOutSilhouette * coverage, coverage, isInnerShadow);
    }

    return premultipliedColor * half(value);
  }

  float rowCoverage(float x, float y, float2 halfSize) {
    float d = min(halfSize.y - radius - abs(y), 0.0) / max(radius, 0.000001);
    float edge = halfSize.x - radius + radius * sqrt(max(1.0 - d * d, 0.0));
    float2 integral = erf2((x + float2(edge, -edge)) * (0.7071067811865476 / blurSigma));
    return 0.5 * (integral.x - integral.y);
  }

  half4 main(float2 p) {
    float outside = distanceOutside(p, shadowBox);
    if (blurSigma <= 0.0) {
      return shade(clamp(0.5 - outside * pixelsPerUnit, 0.0, 1.0), p);
    }

    if (-outside > 3.0 * blurSigma) {
      return shade(1.0, p);
    }

    float2 halfSize = (shadowBox.zw - shadowBox.xy) * 0.5;
    float2 local = p - (shadowBox.xy + shadowBox.zw) * 0.5;

    float2 pastCorner = abs(local) - halfSize;
    if (pastCorner.y > pastCorner.x) {
      local = local.yx;
      halfSize = halfSize.yx;
    }

    float low = local.y - halfSize.y;
    float high = local.y + halfSize.y;
    float start = clamp(-3.0 * blurSigma, low, high);
    float end = clamp(3.0 * blurSigma, low, high);
    if (end <= start) {
      return shade(0.0, p);
    }

    float step = (end - start) / 4.0;
    float y = start + step * 0.5;
    float value = 0.0;
    float weights = 0.0;
    for (int i = 0; i < 4; i++) {
      float weight = gaussian(y);
      value += rowCoverage(local.x, local.y - y, halfSize) * weight;
      weights += weight;
      y += step;
    }

    float2 range = erf2(float2(start, end) * (0.7071067811865476 / blurSigma));
    return shade(value * 0.5 * (range.y - range.x) / weights, p);
  }
`;
var Q2t = `
  ${X2t}

  float rowCoverage(float x, float y, float2 halfSize, float4 rx, float4 ry) {
    float fromTop = halfSize.y + y;
    float fromBottom = halfSize.y - y;
    bool leftTop = fromTop < ry.x;
    bool rightTop = fromTop < ry.y;
    float rl = leftTop ? rx.x : rx.w;
    float rr = rightTop ? rx.y : rx.z;
    float rlY = leftTop ? ry.x : ry.w;
    float rrY = rightTop ? ry.y : ry.z;
    float dl = min((leftTop ? fromTop : fromBottom) - rlY, 0.0) / max(rlY, 0.000001);
    float dr = min((rightTop ? fromTop : fromBottom) - rrY, 0.0) / max(rrY, 0.000001);
    float left = -halfSize.x + rl - rl * sqrt(max(1.0 - dl * dl, 0.0));
    float right = halfSize.x - rr + rr * sqrt(max(1.0 - dr * dr, 0.0));
    float2 integral = 0.5 + 0.5 * erf2((x - float2(left, right)) * (0.7071067811865476 / blurSigma));
    return integral.x - integral.y;
  }

  half4 main(float2 p) {
    if (blurSigma <= 0.0) {
      return shade(roundedRectangleCoverage(p, shadowBox, radiiX, radiiY, pixelsPerUnit), p);
    }

    float2 halfSize = (shadowBox.zw - shadowBox.xy) * 0.5;
    float2 local = p - (shadowBox.xy + shadowBox.zw) * 0.5;
    float4 rx = radiiX;
    float4 ry = radiiY;

    float2 cornerRadii;
    if (local.y < 0.0) {
      cornerRadii = local.x < 0.0 ? float2(rx.x, ry.x) : float2(rx.y, ry.y);
    } else {
      cornerRadii = local.x < 0.0 ? float2(rx.w, ry.w) : float2(rx.z, ry.z);
    }
    float2 pastCorner = abs(local) - halfSize + cornerRadii;
    if (pastCorner.y * cornerRadii.x * cornerRadii.x > pastCorner.x * cornerRadii.y * cornerRadii.y) {
      local = local.yx;
      halfSize = halfSize.yx;
      rx = radiiY.xwzy;
      ry = radiiX.xwzy;
    }

    float low = local.y - halfSize.y;
    float high = local.y + halfSize.y;
    float start = clamp(-3.0 * blurSigma, low, high);
    float end = clamp(3.0 * blurSigma, low, high);
    if (end <= start) {
      return shade(0.0, p);
    }

    float step = (end - start) / 4.0;
    float y = start + step * 0.5;
    float value = 0.0;
    float weights = 0.0;
    for (int i = 0; i < 4; i++) {
      float weight = gaussian(y);
      value += rowCoverage(local.x, local.y - y, halfSize, rx, ry) * weight;
      weights += weight;
      y += step;
    }

    float2 range = erf2(float2(start, end) * (0.7071067811865476 / blurSigma));
    return shade(value * 0.5 * (range.y - range.x) / weights, p);
  }
`;
var $2t = `
  ${X2t}

  half4 main(float2 p) {
    if (blurSigma <= 0.0) {
      return shade(roundedRectangleCoverage(p, shadowBox, radiiX, radiiY, pixelsPerUnit), p);
    }

    float scale = 0.7071067811865476 / blurSigma;
    float2 horizontal = erf2((float2(p.x) - shadowBox.xz) * scale);
    float2 vertical = erf2((float2(p.y) - shadowBox.yw) * scale);
    float value = 0.25 * (horizontal.x - horizontal.y) * (vertical.x - vertical.y);
    return shade(value, p);
  }
`;
var e4t = class {
  constructor() {
    this.roundedRectangleEffect = void 0;
    this.rectangleEffect = void 0;
    this.singleRadiusEffect = void 0;
    this.paint = new q.Paint();
    this.uniformsScratch = new Float32Array(24);
    this.singleRadiusUniformsScratch = new Float32Array(17);
    this.circleScratch = new Float32Array(12);
    let result = q.RuntimeEffect.Make(Q2t, {
      allowPrivateAccess: true,
    });
    if (result.effect) this.roundedRectangleEffect = result.effect;
    else {
      let result4 = Error(`Failed to compile the rounded rectangle shadow shader: ${result.error}`);
      analyticShadowLogger.error(result4.message);
      v2(result4);
    }
    let result2 = q.RuntimeEffect.Make($2t, {
      allowPrivateAccess: true,
    });
    if (result2.effect) this.rectangleEffect = result2.effect;
    else {
      let result4 = Error(`Failed to compile the rectangle shadow shader: ${result2.error}`);
      analyticShadowLogger.error(result4.message);
      v2(result4);
    }
    let result3 = q.RuntimeEffect.Make(Z2t, {
      allowPrivateAccess: true,
    });
    if (result3.effect) this.singleRadiusEffect = result3.effect;
    else {
      let result4 = Error(`Failed to compile the single radius shadow shader: ${result3.error}`);
      analyticShadowLogger.error(result4.message);
      v2(result4);
    }
    this.paint.setAntiAlias(false);
    this.paint.setColorComponents(0, 0, 0, 1);
  }
  isAvailable() {
    return this.roundedRectangleEffect != null;
  }
  drawDropShadow(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    let result = this.makeShader(arg2, arg3, arg4, arg5, arg6, false, arg8, arg9);
    if (result) {
      let paint = this.paint;
      paint.setBlendMode(arg7);
      paint.setShader(result);
      let result2 = o3(1, arg9),
        value = arg5 > 0 ? arg5 * 3 : result2;
      arg1.drawRect4f(
        arg2[0] + arg3 - value,
        arg2[1] + arg4 - value,
        arg2[2] + arg3 + value,
        arg2[3] + arg4 + value,
        paint,
      );
      paint.setShader(void 0);
      result.delete();
    }
  }
  drawBlurredCircle(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let circleScratch = this.circleScratch;
    circleScratch[0] = arg2 - arg4;
    circleScratch[1] = arg3 - arg4;
    circleScratch[2] = arg2 + arg4;
    circleScratch[3] = arg3 + arg4;
    circleScratch[4] = arg4;
    circleScratch[5] = arg4;
    circleScratch[6] = arg4;
    circleScratch[7] = arg4;
    circleScratch[8] = arg4;
    circleScratch[9] = arg4;
    circleScratch[10] = arg4;
    circleScratch[11] = arg4;
    let result = this.makeShader(circleScratch, 0, 0, arg5, arg6, false, false, 1);
    if (result) {
      let paint = this.paint;
      paint.setBlendMode(arg7);
      paint.setShader(result);
      let value = arg4 + arg5 * 3;
      arg1.drawRect4f(arg2 - value, arg3 - value, arg2 + value, arg3 + value, paint);
      paint.setShader(void 0);
      result.delete();
    }
  }
  drawInnerShadow(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    let result = this.makeShader(arg2, arg3, arg4, arg5, arg6, true, false, arg8);
    if (result) {
      let paint = this.paint;
      paint.setBlendMode(arg7);
      paint.setShader(result);
      let result2 = o3(1, arg8);
      arg1.drawRect4f(arg2[0] - result2, arg2[1] - result2, arg2[2] + result2, arg2[3] + result2, paint);
      paint.setShader(void 0);
      result.delete();
    }
  }
  destroy() {
    this.roundedRectangleEffect?.delete();
    this.roundedRectangleEffect = void 0;
    this.rectangleEffect?.delete();
    this.rectangleEffect = void 0;
    this.singleRadiusEffect?.delete();
    this.singleRadiusEffect = void 0;
    this.paint.delete();
  }
  makeShader(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    let roundedRectangleEffect = this.roundedRectangleEffect;
    if (roundedRectangleEffect == null) return;
    let value = arg1[4],
      singleRadiusEffect = this.singleRadiusEffect;
    if (
      singleRadiusEffect &&
      value > 0 &&
      arg1[5] === value &&
      arg1[6] === value &&
      arg1[7] === value &&
      arg1[8] === value &&
      arg1[9] === value &&
      arg1[10] === value &&
      arg1[11] === value &&
      value * 2 <= arg1[2] - arg1[0] &&
      value * 2 <= arg1[3] - arg1[1]
    ) {
      let singleRadiusUniformsScratch = this.singleRadiusUniformsScratch;
      singleRadiusUniformsScratch[0] = arg1[0] + arg2;
      singleRadiusUniformsScratch[1] = arg1[1] + arg3;
      singleRadiusUniformsScratch[2] = arg1[2] + arg2;
      singleRadiusUniformsScratch[3] = arg1[3] + arg3;
      singleRadiusUniformsScratch[4] = value;
      singleRadiusUniformsScratch[5] = arg4;
      singleRadiusUniformsScratch[6] = arg5[0] * arg5[3];
      singleRadiusUniformsScratch[7] = arg5[1] * arg5[3];
      singleRadiusUniformsScratch[8] = arg5[2] * arg5[3];
      singleRadiusUniformsScratch[9] = arg5[3];
      singleRadiusUniformsScratch[10] = +!!arg6;
      singleRadiusUniformsScratch[11] = +!!arg7;
      singleRadiusUniformsScratch[12] = arg1[0];
      singleRadiusUniformsScratch[13] = arg1[1];
      singleRadiusUniformsScratch[14] = arg1[2];
      singleRadiusUniformsScratch[15] = arg1[3];
      singleRadiusUniformsScratch[16] = arg8;
      return singleRadiusEffect.makeShader(singleRadiusUniformsScratch);
    }
    let uniformsScratch = this.uniformsScratch;
    uniformsScratch[0] = arg1[0] + arg2;
    uniformsScratch[1] = arg1[1] + arg3;
    uniformsScratch[2] = arg1[2] + arg2;
    uniformsScratch[3] = arg1[3] + arg3;
    uniformsScratch[4] = arg1[4];
    uniformsScratch[5] = arg1[6];
    uniformsScratch[6] = arg1[8];
    uniformsScratch[7] = arg1[10];
    uniformsScratch[8] = arg1[5];
    uniformsScratch[9] = arg1[7];
    uniformsScratch[10] = arg1[9];
    uniformsScratch[11] = arg1[11];
    uniformsScratch[12] = arg4;
    uniformsScratch[13] = arg5[0] * arg5[3];
    uniformsScratch[14] = arg5[1] * arg5[3];
    uniformsScratch[15] = arg5[2] * arg5[3];
    uniformsScratch[16] = arg5[3];
    uniformsScratch[17] = +!!arg6;
    uniformsScratch[18] = +!!arg7;
    uniformsScratch[19] = arg1[0];
    uniformsScratch[20] = arg1[1];
    uniformsScratch[21] = arg1[2];
    uniformsScratch[22] = arg1[3];
    uniformsScratch[23] = arg8;
    let rectangleEffect = this.rectangleEffect,
      value2;
    value2 =
      rectangleEffect && arg1[4] === 0 && arg1[6] === 0 && arg1[8] === 0 && arg1[10] === 0
        ? rectangleEffect
        : roundedRectangleEffect;
    return value2.makeShader(uniformsScratch);
  }
};
var dw = 256;
var fw = (function (arg1) {
  arg1[(arg1.Fallback = 0)] = `Fallback`;
  arg1[(arg1.Gpu = 1)] = `Gpu`;
  arg1[(arg1.GpuMultisampled = 2)] = `GpuMultisampled`;
  return arg1;
})({});
var t4t = class {
  constructor(arg1, arg2) {
    this.surface = arg1;
    this.kind = arg2;
  }
};
function pw(arg1, arg2, arg3, arg4) {
  let value;
  switch (arg4) {
    case 0:
      value = q.MakeSurface(arg2, arg3);
      break;
    case 1:
    case 2:
      if (arg1.canvas.grContext) {
        let number = 1;
        arg4 === 2 && (number = Math.min(4, arg1.canvas.maxSamples));
        value = q.MakeRenderTarget(
          arg1.canvas.grContext,
          {
            width: Math.ceil(arg2 / dw) * dw,
            height: Math.ceil(arg3 / dw) * dw,
            colorType: q.ColorType.RGBA_8888,
            alphaType: q.AlphaType.Premul,
            colorSpace: q.ColorSpace.SRGB,
          },
          number,
        );
      }
      break;
    default:
      throw Error(`Unhandled render target kind: ${arg4}`);
  }
  if (value) return new t4t(value, arg4);
}

var n4t = 4;
var r4t = 0.25;
var i4t = 12;
var a4t = Math.ceil(i4t / 2);
var mw = (function (arg1) {
  arg1[(arg1.Decal = 0)] = `Decal`;
  arg1[(arg1.Clamp = 1)] = `Clamp`;
  return arg1;
})({});
var o4t = 0;
var s4t = 4;
var c4t = 5;
var l4t = 6;
var u4t = 10;
var d4t = 11;
var f4t = 12;
var p4t = 24;
var m4t = 30;
var h4t = `
  uniform shader image;
  uniform float4 tapBounds;
  uniform half centerWeight;
  uniform float pairCount;
  uniform half4 color;
  uniform half ditherAmplitude;
  uniform half invert;
  uniform float2 offsets[${a4t}];
  uniform half weights[${a4t}];

  ${uw}

  half4 tap(float2 position) {
    return image.eval(clamp(position, tapBounds.xy, tapBounds.zw));
  }

  half4 main(float2 position) {
    half4 sum = tap(position) * centerWeight;

    for (int i = 0; i < ${a4t}; i++) {
      if (float(i) >= pairCount) {
        break;
      }

      sum += (tap(position + offsets[i]) + tap(position - offsets[i])) * weights[i];
    }

    sum = mix(sum, half4(1) - sum, invert);

    half4 result = dither4(sum, ditherAmplitude);
    result.rgb = min(result.rgb, result.aaa);

    return color * result;
  }
`;
var hw = class {
  constructor() {
    this.originX = 0;
    this.originY = 0;
    this.scale = 0;
    this.width = 0;
    this.height = 0;
    this.sigmaTexels = 0;
    this.kernelRadius = 0;
    this.drawRunsVerticalPass = false;
    this.tileMode = 0;
    this.clampTexels = new Q4();
    this.outputTexels = new Q4();
  }
};
var gw = class {
  constructor() {
    this.deviceScale = 0;
    this.visibleBounds = new Q4();
  }
};
var g4t = class {
  constructor(arg1) {
    this.renderer = arg1;
    this.deviceToLocalScratch = new w6();
    this.uniformsScratch = new Float32Array(m4t);
    this.shaderChildrenScratch = [void 0];
    this.texturePaint = new q.Paint();
    this.imageMatrixScratch = new Float32Array([1, 0, 0, 0, 1, 0, 0, 0, 1]);
    let result = q.RuntimeEffect.Make(h4t, {
      allowPrivateAccess: true,
    });
    if (!result.effect) throw Error(`Failed to compile the blur shader: ${result.error}`);
    this.blurEffect = result.effect;
    this.texturePaint.setAntiAlias(false);
    this.texturePaint.setColorComponents(1, 1, 1, 1);
  }
  readCanvasView(arg1, arg2) {
    let localToDevice = arg2.getLocalToDevice();
    arg1.deviceScale = Math.sqrt(
      localToDevice[0] * localToDevice[0] + localToDevice[4] * localToDevice[4],
    );
    let visibleBounds = arg1.visibleBounds;
    if (arg1.deviceScale > 0) {
      let deviceClipBounds = arg2.getDeviceClipBounds();
      visibleBounds.set(
        deviceClipBounds[0],
        deviceClipBounds[1],
        deviceClipBounds[2],
        deviceClipBounds[3],
      );
      let deviceToLocalScratch = this.deviceToLocalScratch;
      deviceToLocalScratch.set(
        localToDevice[0],
        localToDevice[4],
        localToDevice[1],
        localToDevice[5],
        localToDevice[3],
        localToDevice[7],
      );
      deviceToLocalScratch.invert();
      visibleBounds.transform(deviceToLocalScratch);
    } else visibleBounds.set(0, 0, 0, 0);
  }
  planSource(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let value = Math.min(arg4.minX, arg5.minX) + arg6,
      value2 = Math.min(arg4.minY, arg5.minY) + arg7,
      value3 = Math.max(arg4.maxX, arg5.maxX) + arg6,
      value4 = Math.max(arg4.maxY, arg5.maxY) + arg7,
      result = Math.min(arg3, n4t / arg2),
      grContext = this.renderer.canvas.grContext;
    if (grContext) {
      let value7 = grContext.maxTextureSize() - 4,
        result2 = Math.max(value3 - value, value4 - value2);
      result2 * result > value7 && (result = value7 / result2);
    }
    arg1.scale = result;
    let value5 = Math.floor(value * result) - 1,
      value6 = Math.floor(value2 * result) - 1;
    arg1.originX = value5 / result - arg6;
    arg1.originY = value6 / result - arg7;
    arg1.width = Math.ceil(value3 * result) + 1 - value5;
    arg1.height = Math.ceil(value4 * result) + 1 - value6;
    arg1.sigmaTexels = arg2 * result;
    arg1.kernelRadius = Math.min(i4t, Math.ceil(arg1.sigmaTexels * 3));
    arg1.drawRunsVerticalPass = result === arg3;
    arg1.tileMode = 0;
    arg1.outputTexels.set(
      Math.floor((arg4.minX + arg6) * result) - value5,
      Math.floor((arg4.minY + arg7) * result) - value6,
      Math.ceil((arg4.maxX + arg6) * result) - value5,
      Math.ceil((arg4.maxY + arg7) * result) - value6,
    );
  }
  createSource(arg1, arg2) {
    let Fallback = fw.Fallback;
    this.renderer.usesGpuEffects(arg2) && (Fallback = fw.GpuMultisampled);
    return pw(this.renderer, arg1.width, arg1.height, Fallback);
  }
  blur(arg1, arg2) {
    switch (arg2.kind) {
      case fw.Fallback:
        return this.blurWithFallback(arg1, arg2);
      case fw.Gpu:
      case fw.GpuMultisampled:
        return this.blurOnGpu(arg1, arg2);
      default: {
        let kind = arg2.kind;
        throw Error(`Unhandled render target kind: ${kind}`);
      }
    }
  }
  draw(arg1, arg2, arg3, arg4, arg5) {
    let texturePaint = this.texturePaint;
    switch ((texturePaint.setBlendMode(arg4), texturePaint.setAlphaf(arg5), arg3.kind)) {
      case fw.Fallback: {
        let outputTexels = arg2.outputTexels,
          result = arg3.surface.makeImageSnapshot();
        arg1.drawImageRect(
          result,
          [outputTexels.minX, outputTexels.minY, outputTexels.maxX, outputTexels.maxY],
          [
            arg2.originX + outputTexels.minX / arg2.scale,
            arg2.originY + outputTexels.minY / arg2.scale,
            arg2.originX + outputTexels.maxX / arg2.scale,
            arg2.originY + outputTexels.maxY / arg2.scale,
          ],
          texturePaint,
          false,
          q.FilterMode.Linear,
          q.MipmapMode.None,
        );
        result.delete();
        break;
      }
      case fw.Gpu:
      case fw.GpuMultisampled: {
        let result = this.makeShader(arg2, arg3, 0, 0, [1, 1, 1, 1], 0);
        texturePaint.setShader(result);
        this.drawOutput(arg1, arg2, 0, 0, texturePaint);
        texturePaint.setShader(void 0);
        result.delete();
        break;
      }
      default: {
        let kind = arg3.kind;
        throw Error(`Unhandled render target kind: ${kind}`);
      }
    }
    texturePaint.setAlphaf(1);
  }
  drawOutput(arg1, arg2, arg3, arg4, arg5) {
    let outputTexels = arg2.outputTexels,
      value = arg2.originX + arg3,
      value2 = arg2.originY + arg4;
    arg1.drawRect4f(
      value + outputTexels.minX / arg2.scale,
      value2 + outputTexels.minY / arg2.scale,
      value + outputTexels.maxX / arg2.scale,
      value2 + outputTexels.maxY / arg2.scale,
      arg5,
    );
  }
  makeShader(arg1, arg2, arg3, arg4, arg5, arg6) {
    let imageMatrixScratch = this.imageMatrixScratch;
    imageMatrixScratch[0] = 1 / arg1.scale;
    imageMatrixScratch[2] = arg1.originX + arg3;
    imageMatrixScratch[4] = 1 / arg1.scale;
    imageMatrixScratch[5] = arg1.originY + arg4;
    let result = arg2.surface.makeImageSnapshot(),
      value;
    switch (arg2.kind) {
      case fw.Fallback:
        value = result.makeShaderOptions(
          q.TileMode.Clamp,
          q.TileMode.Clamp,
          q.FilterMode.Linear,
          q.MipmapMode.None,
          imageMatrixScratch,
        );
        break;
      case fw.Gpu:
      case fw.GpuMultisampled: {
        arg1.drawRunsVerticalPass ? this.setPassUniforms(arg1, 1) : this.setPassUniforms(arg1, 2);
        let uniformsScratch = this.uniformsScratch;
        uniformsScratch[l4t] = arg5[0] * arg5[3];
        uniformsScratch[7] = arg5[1] * arg5[3];
        uniformsScratch[8] = arg5[2] * arg5[3];
        uniformsScratch[9] = arg5[3];
        uniformsScratch[u4t] = 0.5 / (255 * arg5[3]);
        uniformsScratch[d4t] = arg6;
        let result2 = result.makeShaderOptions(
          q.TileMode.Clamp,
          q.TileMode.Clamp,
          q.FilterMode.Linear,
          q.MipmapMode.None,
        );
        this.shaderChildrenScratch[0] = result2;
        value = this.blurEffect.makeShaderWithChildren(
          uniformsScratch,
          this.shaderChildrenScratch,
          imageMatrixScratch,
        );
        this.shaderChildrenScratch[0] = void 0;
        result2.delete();
        break;
      }
      default: {
        let kind = arg2.kind;
        throw Error(`Unhandled render target kind: ${kind}`);
      }
    }
    result.delete();
    return value;
  }
  destroy() {
    this.blurEffect.delete();
    this.texturePaint.delete();
  }
  blurWithFallback(arg1, arg2) {
    let result = pw(this.renderer, arg1.width, arg1.height, fw.Fallback);
    if (result) {
      let items = [0, 0, arg1.width, arg1.height],
        Decal = q.TileMode.Decal;
      switch (arg1.tileMode) {
        case 0:
          break;
        case 1: {
          let clampTexels = arg1.clampTexels;
          items = [clampTexels.minX, clampTexels.minY, clampTexels.maxX, clampTexels.maxY];
          Decal = q.TileMode.Clamp;
          break;
        }
        default: {
          let tileMode = arg1.tileMode;
          throw Error(`Unhandled blur tile mode: ${tileMode}`);
        }
      }
      let result2 = arg2.surface.makeImageSnapshot(),
        result3 = q.ImageFilter.MakeBlur(arg1.sigmaTexels, arg1.sigmaTexels, Decal, void 0),
        paint = new q.Paint();
      paint.setBlendMode(q.BlendMode.Src);
      paint.setImageFilter(result3);
      result.surface
        .getCanvas()
        .drawImageRect(result2, items, items, paint, false, q.FilterMode.Linear, q.MipmapMode.None);
      paint.delete();
      result3.delete();
      result2.delete();
    }
    return result;
  }
  blurOnGpu(arg1, arg2) {
    let result = pw(this.renderer, arg1.width, arg1.height, fw.Gpu);
    if (!result) return;
    this.setPassUniforms(arg1, 0);
    this.runPass(arg1, arg2, result);
    let value = result;
    arg1.drawRunsVerticalPass ||
      ((value = pw(this.renderer, arg1.width, arg1.height, fw.Gpu)),
      value && (this.setPassUniforms(arg1, 1), this.runPass(arg1, result, value)),
      result.surface.delete());
    return value;
  }
  runPass(arg1, arg2, arg3) {
    let uniformsScratch = this.uniformsScratch;
    uniformsScratch[l4t] = 1;
    uniformsScratch[7] = 1;
    uniformsScratch[8] = 1;
    uniformsScratch[9] = 1;
    uniformsScratch[u4t] = 0;
    uniformsScratch[d4t] = 0;
    let result = arg2.surface.makeImageSnapshot(),
      result2 = result.makeShaderOptions(
        q.TileMode.Clamp,
        q.TileMode.Clamp,
        q.FilterMode.Linear,
        q.MipmapMode.None,
      );
    this.shaderChildrenScratch[0] = result2;
    let result3 = this.blurEffect.makeShaderWithChildren(uniformsScratch, this.shaderChildrenScratch);
    this.shaderChildrenScratch[0] = void 0;
    let texturePaint = this.texturePaint;
    texturePaint.setBlendMode(q.BlendMode.Src);
    texturePaint.setShader(result3);
    arg3.surface.getCanvas().drawRect4f(0, 0, arg1.width, arg1.height, texturePaint);
    texturePaint.setShader(void 0);
    result3.delete();
    result2.delete();
    result.delete();
  }
  setPassUniforms(arg1, arg2) {
    let uniformsScratch = this.uniformsScratch,
      number = 0,
      number2 = 0,
      number3 = 0,
      value = false,
      value2 = false;
    switch (arg2) {
      case 0:
        ((number = 1), (number3 = arg1.kernelRadius), (value = true), (value2 = true));
        break;
      case 1:
        ((number2 = 1), (number3 = arg1.kernelRadius), (value2 = true));
        break;
      case 2:
        break;
      default:
        throw Error(`Unhandled blur pass: ${arg2}`);
    }
    switch (
      ((uniformsScratch[o4t] = -1e6),
      (uniformsScratch[1] = -1e6),
      (uniformsScratch[2] = 1e6),
      (uniformsScratch[3] = 1e6),
      arg1.tileMode)
    ) {
      case 0:
        break;
      case 1: {
        let clampTexels = arg1.clampTexels;
        value &&
          ((uniformsScratch[o4t] = clampTexels.minX + 0.5),
          (uniformsScratch[2] = clampTexels.maxX - 0.5));
        value2 &&
          ((uniformsScratch[1] = clampTexels.minY + 0.5), (uniformsScratch[3] = clampTexels.maxY - 0.5));
        break;
      }
      default: {
        let tileMode = arg1.tileMode;
        throw Error(`Unhandled blur tile mode: ${tileMode}`);
      }
    }
    let sigmaTexels = arg1.sigmaTexels,
      value3 = -1 / (2 * sigmaTexels * sigmaTexels),
      result = Math.ceil(number3 / 2);
    uniformsScratch[c4t] = result;
    let number4 = 1;
    for (let number5 = 0; number5 < result; number5++) {
      let value4 = number5 * 2 + 1,
        value5 = value4 + 1,
        result2 = Math.exp(value4 * value4 * value3),
        value6 = value5 <= number3 ? Math.exp(value5 * value5 * value3) : 0,
        value7 = result2 + value6,
        value8 = (value4 * result2 + value5 * value6) / value7;
      uniformsScratch[f4t + number5 * 2] = value8 * number;
      uniformsScratch[f4t + number5 * 2 + 1] = value8 * number2;
      uniformsScratch[p4t + number5] = value7;
      number4 += value7 * 2;
    }
    uniformsScratch[s4t] = 1 / number4;
    for (let number5 = 0; number5 < result; number5++) uniformsScratch[p4t + number5] /= number4;
  }
};
function _w(arg1, arg2) {
  return arg1 * arg2 >= r4t;
}

var _4t = class {
  constructor(arg1) {
    this.renderer = arg1;
    this.renderingBackdrop = false;
    this.planScratch = new hw();
    this.canvasViewScratch = new gw();
    this.cullScratch = new Q4();
    this.outputBoundsScratch = new Q4();
    this.sourceBoundsScratch = new Q4();
  }
  draw(arg1, arg2, arg3, arg4) {
    if (this.renderingBackdrop) return;
    let canvasViewScratch = this.canvasViewScratch;
    this.renderer.blurRenderer.readCanvasView(canvasViewScratch, arg1);
    let value = canvasViewScratch.deviceScale * this.renderer.effectRasterScale(arg4);
    if (!_w(arg3, value)) return;
    let outputBoundsScratch = this.outputBoundsScratch;
    if (
      (outputBoundsScratch.copyFrom(arg2.getSilhouetteLocalBounds()),
      outputBoundsScratch.clip(canvasViewScratch.visibleBounds),
      outputBoundsScratch.minX >= outputBoundsScratch.maxX ||
        outputBoundsScratch.minY >= outputBoundsScratch.maxY)
    )
      return;
    let sourceBoundsScratch = this.sourceBoundsScratch;
    sourceBoundsScratch.copyFrom(outputBoundsScratch);
    sourceBoundsScratch.inflate(_6(arg3));
    let result = arg2.getWorldMatrix().clone();
    result.invert();
    let planScratch = this.planScratch;
    this.renderer.blurRenderer.planSource(
      planScratch,
      arg3,
      value,
      outputBoundsScratch,
      sourceBoundsScratch,
      -result.tx,
      -result.ty,
    );
    result.translate(-planScratch.originX, -planScratch.originY);
    result.scale(planScratch.scale, planScratch.scale);
    let result2 = this.renderSource(arg2, planScratch, result, arg4);
    if (!result2) return;
    let value2;
    try {
      value2 = this.renderer.blurRenderer.blur(planScratch, result2);
    } finally {
      result2.surface.delete();
    }
    if (value2 != null) {
      if (!this.backdropIsSolid()) {
        let paint = new q.Paint();
        paint.setAntiAlias(true);
        paint.setBlendMode(q.BlendMode.DstOut);
        this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Full, paint);
        paint.delete();
        this.renderer.silhouetteRenderer.beginSilhouetteMask(arg1, arg2, q.BlendMode.Plus);
        this.renderer.blurRenderer.draw(arg1, planScratch, value2, q.BlendMode.SrcOver, 1);
        this.renderer.silhouetteRenderer.endSilhouetteMask(arg1, arg2);
      } else if (this.renderer.silhouetteRenderer.describe(arg2).childrenIncluded)
        (this.renderer.silhouetteRenderer.beginSilhouetteMask(arg1, arg2, q.BlendMode.SrcOver),
          this.renderer.blurRenderer.draw(arg1, planScratch, value2, q.BlendMode.SrcOver, 1),
          this.renderer.silhouetteRenderer.endSilhouetteMask(arg1, arg2));
      else {
        let result3 = this.renderer.blurRenderer.makeShader(planScratch, value2, 0, 0, [1, 1, 1, 1], 0),
          paint = new q.Paint();
        paint.setAntiAlias(true);
        paint.setShader(result3);
        this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Full, paint);
        paint.delete();
        result3.delete();
      }
      value2.surface.delete();
    }
  }
  get isRenderingBackdrop() {
    return this.renderingBackdrop;
  }
  backdropIsSolid() {
    return (this.renderer.currentJob?.backgroundColor[3] ?? 0) >= 1;
  }
  renderSource(arg1, arg2, arg3, arg4) {
    let page = arg1.page,
      currentJob = this.renderer.currentJob;
    if (page == null || currentJob == null) return;
    let worldMatrix = arg1.getWorldMatrix(),
      cullScratch = this.cullScratch;
    cullScratch.setXYWH(arg2.originX, arg2.originY, arg2.width / arg2.scale, arg2.height / arg2.scale);
    cullScratch.transform(worldMatrix);
    let options = {
      nodes: page.isolatedChildren(),
      transform: arg3,
      cullBounds: cullScratch,
      scale: 1,
      width: arg2.width,
      height: arg2.height,
      worldTransform: true,
      backgroundColor: currentJob.backgroundColor,
      stopBefore: {
        node: arg1,
      },
    };
    if (arg4 === Ow.Prefetch) {
      this.renderingBackdrop = true;
      try {
        Iw(this.renderer, options);
      } finally {
        this.renderingBackdrop = false;
      }
      return;
    }
    let result = this.renderer.blurRenderer.createSource(arg2, arg4);
    if (!result) return;
    let value = kw(arg4) ? Ow.Backdrop : arg4,
      canvas = result.surface.getCanvas(),
      result2 = canvas.save();
    canvas.clipRect([0, 0, arg2.width, arg2.height], q.ClipOp.Intersect, false);
    this.renderingBackdrop = true;
    try {
      Fw(this.renderer, canvas, options, value);
    } finally {
      this.renderingBackdrop = false;
      canvas.restoreToCount(result2);
    }
    return result;
  }
};
var generatingEffectLogger = new Logger(`pencil-editor:generating-effect`);
var y4t = 0.8;
var b4t = 0.9;
var x4t = [`#1d2370`, `#3a58ff`, `#6aaeff`, `#e6f3ff`];
var S4t = [`#8fc2ff`, `#4a8dff`, `#3a6bff`, `#4a78ff`];
var C4t = [`#3b1a10`, `#ff6b3d`, `#ffb070`, `#fff0dc`];
var w4t = [`#ffd39e`, `#ffb15e`, `#ff9550`, `#fb7f5c`];
var T4t = [`#a9c8ff`, `#ffcfa6`];
var vw = 3.3;
var E4t = `
  uniform float4 box;
  uniform float4 radii;
  uniform float4 softRadii;
  uniform float pixelsPerUnit;
  uniform float perimeter;
  uniform float core;
  uniform float reveal;
  uniform float time;
  uniform float spread;
  uniform float seed;
  uniform float strength;
  uniform float finish;

  ${uw}

  float hash(float3 p) {
    p = fract(p * float3(0.1031, 0.1030, 0.0973));
    p += dot(p, p.yxz + 33.33);
    return fract((p.x + p.y) * p.z);
  }

  float noise(float3 x) {
    float3 i = floor(x);
    float3 f = fract(x);
    f = f * f * (3.0 - 2.0 * f);

    float a = mix(hash(i), hash(i + float3(1.0, 0.0, 0.0)), f.x);
    float b = mix(hash(i + float3(0.0, 1.0, 0.0)), hash(i + float3(1.0, 1.0, 0.0)), f.x);
    float c = mix(hash(i + float3(0.0, 0.0, 1.0)), hash(i + float3(1.0, 0.0, 1.0)), f.x);
    float d = mix(hash(i + float3(0.0, 1.0, 1.0)), hash(i + float3(1.0, 1.0, 1.0)), f.x);

    return mix(mix(a, b, f.y), mix(c, d, f.y), f.z);
  }

  float distanceOutside(float2 p, float4 r) {
    float distance = max(max(box.x - p.x, p.x - box.z), max(box.y - p.y, p.y - box.w));

    float2 center = box.xy + r.x;
    if (p.x < center.x && p.y < center.y) {
      distance = max(distance, length(p - center) - r.x);
    }

    center = float2(box.z - r.y, box.y + r.y);
    if (p.x > center.x && p.y < center.y) {
      distance = max(distance, length(p - center) - r.y);
    }

    center = box.zw - r.z;
    if (p.x > center.x && p.y > center.y) {
      distance = max(distance, length(p - center) - r.z);
    }

    center = float2(box.x + r.w, box.w - r.w);
    if (p.x < center.x && p.y > center.y) {
      distance = max(distance, length(p - center) - r.w);
    }

    return distance;
  }

  float perimeterPosition(float2 p) {
    float left = box.x;
    float top = box.y;
    float right = box.z;
    float bottom = box.w;

    float quarter = 1.5707963268;
    float topLength = right - left - radii.x - radii.y;
    float rightStart = topLength + quarter * radii.y;
    float rightLength = bottom - top - radii.y - radii.z;
    float bottomStart = rightStart + rightLength + quarter * radii.z;
    float bottomLength = right - left - radii.z - radii.w;
    float leftStart = bottomStart + bottomLength + quarter * radii.w;
    float leftLength = bottom - top - radii.w - radii.x;

    float distance = top - p.y;
    float position = p.x - (left + radii.x);
    if (p.x - right > distance) {
      distance = p.x - right;
      position = rightStart + p.y - (top + radii.y);
    }
    if (p.y - bottom > distance) {
      distance = p.y - bottom;
      position = bottomStart + (right - radii.z) - p.x;
    }
    if (left - p.x > distance) {
      distance = left - p.x;
      position = leftStart + (bottom - radii.w) - p.y;
    }

    float2 center = float2(right - radii.y, top + radii.y);
    if (p.x > center.x && p.y < center.y && length(p - center) - radii.y >= distance) {
      distance = length(p - center) - radii.y;
      position = topLength + radii.y * atan(p.x - center.x, center.y - p.y);
    }

    center = float2(right - radii.z, bottom - radii.z);
    if (p.x > center.x && p.y > center.y && length(p - center) - radii.z >= distance) {
      distance = length(p - center) - radii.z;
      position = rightStart + rightLength + radii.z * atan(p.y - center.y, p.x - center.x);
    }

    center = float2(left + radii.w, bottom - radii.w);
    if (p.x < center.x && p.y > center.y && length(p - center) - radii.w >= distance) {
      distance = length(p - center) - radii.w;
      position = bottomStart + bottomLength + radii.w * atan(center.x - p.x, p.y - center.y);
    }

    center = float2(left + radii.x, top + radii.x);
    if (p.x < center.x && p.y < center.y && length(p - center) - radii.x >= distance) {
      position = leftStart + leftLength + radii.x * atan(center.y - p.y, center.x - p.x);
    }

    return position;
  }

  half4 main(float2 p) {
    float outside = distanceOutside(p, radii);
    float coverage = clamp(outside * pixelsPerUnit + 1.5, 0.0, 1.0);
    float inside = -outside * pixelsPerUnit;
    float rim = smoothstep(-0.5, 0.5, inside) * (1.0 - smoothstep(1.0, 3.0, inside));

    float finishing = step(0.0, finish);
    float flash = finishing * sin(3.14159265 * clamp(finish / 0.65, 0.0, 1.0));
    float innerReach = spread * pixelsPerUnit * 1.6;
    float innerFlash = flash * smoothstep(-0.5, 0.5, inside) * exp(-inside / (innerReach * 0.25));
    innerFlash *= 1.0 - smoothstep(innerReach * 0.6, innerReach, inside);
    float soft = max(distanceOutside(p, softRadii), 0.0);
    bool empty = coverage <= 0.0 && rim <= 0.0 && innerFlash <= 0.0;
    if (empty || soft > spread * ${vw.toFixed(2)} || reveal <= 0.0) {
      return half4(0.0);
    }

    float around = perimeterPosition(p) / perimeter * 6.2831853;
    float beat = time / ${(3.2).toFixed(2)};
    float breath = 0.5 - 0.5 * cos(beat * 6.2831853);

    float height = max(box.w - box.y, 1.0);
    float fallDistance = ((p.y - box.y) / height - (fract(beat) * 1.6 - 0.3)) / 0.22;
    float fall = exp(-fallDistance * fallDistance);

    float fade = 1.0 - finishing * smoothstep(0.35, 1.0, finish);

    float phase = around + seed;
    float3 q = float3(cos(phase) * 0.8, sin(phase) * 0.8, time * 0.06 + seed);
    float3 drift = float3(cos(around) * 0.7, sin(around) * 0.7, time * 0.04 + seed + 11.0);
    float warp = (noise(drift) - 0.5) * 2.0 + (noise(q) - 0.5) * 1.1;
    float amount = noise(q * 1.7 + 4.3);

    float first = 0.5 + 0.5 * cos(phase * 5.0 + warp);
    float second = 0.5 + 0.5 * cos((around + seed * 1.7) * 3.0 + warp * 0.7 + 1.3);
    float swell = smoothstep(0.0, 1.0, (0.55 * first + 0.45 * second) * (0.4 + 0.6 * amount));

    float thickness = spread * mix(0.65, 1.0, breath) * mix(0.5, 1.0, reveal);
    float halo = (0.15 + 0.85 * swell) * exp(-soft / thickness);
    halo *= 1.0 - smoothstep(thickness * 1.2, thickness * 2.4, soft);

    float glint = exp(-soft / core) * (0.3 + 0.9 * swell);
    float glow = ((halo + 0.5 * glint) * coverage + rim * 0.55) * (1.0 + 0.7 * flash) + innerFlash * 0.45;
    glow *= mix(0.6, 1.0, breath) * (0.75 + 0.6 * fall) * fade * reveal;
    float energy = dither(clamp(glow * 0.5 * strength, 0.0, 1.0), 0.5 / 255.0);

    float hazeFalloff = 1.0 - clamp(soft / (spread * ${vw.toFixed(2)}), 0.0, 1.0);
    float haze = hazeFalloff * hazeFalloff * hazeFalloff;
    haze *= mix(0.75, 1.0, breath) * (1.0 + 0.5 * flash) * fade;
    haze = dither(clamp(haze * 0.5 * coverage * reveal * reveal * strength, 0.0, 1.0), 1.0 / 255.0);

    float colorFirst = 0.5 + 0.5 * cos((around - beat * ${(0.7853981625).toFixed(6)} + seed) * 3.0 + warp * 0.7);
    float colorSecond = 0.5 + 0.5 * cos((around + beat * ${(6.2831853 / 12).toFixed(6)} + seed * 2.3) * 2.0 + warp * 0.5 + 2.1);
    float tint = smoothstep(0.0, 1.0, (0.6 * colorFirst + 0.4 * colorSecond) * (0.4 + 0.6 * amount));
    tint = mix(tint, 0.8, flash * 0.6) * smoothstep(0.5, 1.0, reveal);

    float weight = max(energy, haze);

    return half4(half(energy), half(tint * weight), half(haze), half(weight));
  }
`;
var D4t = `
  float3 oklabToSrgb(float3 lab) {
    float l = lab.x + 0.3963377774 * lab.y + 0.2158037573 * lab.z;
    float m = lab.x - 0.1055613458 * lab.y - 0.0638541728 * lab.z;
    float s = lab.x - 0.0894841775 * lab.y - 1.2914855480 * lab.z;
    l = l * l * l;
    m = m * m * m;
    s = s * s * s;

    float3 rgb = float3(
      4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s,
      -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s,
      -0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s
    );
    rgb = clamp(rgb, 0.0, 1.0);

    return mix(rgb * 12.92, 1.055 * pow(rgb, float3(1.0 / 2.4)) - 0.055, step(0.0031308, rgb));
  }

  float luminance(float3 srgb) {
    float3 linear = mix(srgb / 12.92, pow((srgb + 0.055) / 1.055, float3(2.4)), step(0.04045, srgb));
    return dot(linear, float3(0.2126, 0.7152, 0.0722));
  }

  float3 rampStep(float e, float3 c0, float3 c1, float3 c2, float3 c3) {
    if (e < 0.35) {
      return mix(c0, c1, smoothstep(0.0, 0.35, e));
    }
    if (e < 0.75) {
      return mix(c1, c2, smoothstep(0.35, 0.75, e));
    }
    return mix(c2, c3, smoothstep(0.75, 1.3, e));
  }

  float3 ramp(float e, float darkness) {
    float3 dark = rampStep(e, ${yw(x4t)});
    float3 light = rampStep(e, ${yw(S4t)});
    return mix(light, dark, darkness);
  }

  float3 warmRamp(float e, float darkness) {
    float3 dark = rampStep(e, ${yw(C4t)});
    float3 light = rampStep(e, ${yw(w4t)});
    return mix(light, dark, darkness);
  }

  half4 main(half4 src, half4 dst) {
    if (src.a <= 0.0) {
      return dst;
    }

    float3 backdrop = dst.a > 0.0 ? float3(dst.rgb) / float(dst.a) : float3(0.0);
    float darkness = clamp((0.6 - luminance(clamp(backdrop, 0.0, 1.0))) / 0.45, 0.0, 1.0);

    float energy = src.r * mix(3.0, 1.6, darkness);

    float3 lab = ramp(energy, darkness);
    float alpha = 1.0 - exp(-2.0 * energy);

    float tint = clamp(float(src.g) / float(src.a), 0.0, 1.0);
    float warmth = smoothstep(mix(0.45, 0.2, darkness), mix(0.8, 1.0, darkness), tint) * 0.85;
    float3 warm = warmRamp(energy, darkness);
    float cool = 1.0 - warmth;
    lab = float3(mix(lab.x, warm.x, warmth), lab.yz * cool * cool + warm.yz * warmth * warmth);

    float nearEdge = smoothstep(0.2, 0.45, float(src.r));
    float hot = smoothstep(0.3, 0.85, warmth) * nearEdge * 0.9 * darkness;
    lab = mix(lab, float3(0.98, 0.006, 0.025), hot);

    float hazeAlpha = (1.0 - exp(-2.5 * float(src.b))) * 0.85 * (1.0 - darkness);
    float3 hazeLab = mix(${yw(T4t)}, warmth);
    float under = hazeAlpha * (1.0 - alpha);
    float total = alpha + under;
    lab = total > 0.0 ? (lab * alpha + hazeLab * under) / total : lab;
    alpha = total;

    float additive = darkness * 0.8;
    float3 rgb = oklabToSrgb(lab) * alpha * (1.0 + 0.6 * additive);
    float coverage = alpha * (1.0 - additive);

    return half4(half3(rgb) + dst.rgb * half(1.0 - coverage), half(coverage) + dst.a * half(1.0 - coverage));
  }
`;
var O4t = class {
  constructor(arg1) {
    this.effects = [];
    this.shaderEffect = void 0;
    this.blender = void 0;
    this.paint = new q.Paint();
    this.layerPaint = new q.Paint();
    this.uniforms = new Float32Array(21);
    this.matrix = new Float32Array(9);
    this.glowBounds = new Q4();
    this.sceneManager = arg1;
    let result = q.RuntimeEffect.Make(E4t, {
        allowPrivateAccess: true,
      }),
      result2 = q.RuntimeEffect.MakeForBlender(D4t);
    if (result.effect && result2.effect)
      ((this.shaderEffect = result.effect),
        (this.blender = result2.effect.makeBlender(void 0)),
        result2.effect.delete());
    else {
      result.effect?.delete();
      result2.effect?.delete();
      let result3 = Error(`Failed to compile the generating effect: ${result.error ?? result2.error}`);
      generatingEffectLogger.error(result3.message);
      v2(result3);
    }
    this.paint.setAntiAlias(false);
    this.paint.setBlendMode(q.BlendMode.Plus);
    this.layerPaint.setBlender(this.blender);
  }
  destroy() {
    this.layerPaint.setBlender(void 0);
    this.blender?.delete();
    this.blender = void 0;
    this.shaderEffect?.delete();
    this.shaderEffect = void 0;
    this.paint.delete();
    this.layerPaint.delete();
    this.effects.length = 0;
  }
  add(arg1) {
    if (mx) return;
    let options = {
      node: arg1,
      startTime: performance.now(),
      endTime: void 0,
      seed: Math.random() * 100,
    };
    this.effects.push(options);
    this.sceneManager.requestFrame();
    return options;
  }
  fadeOut(arg1) {
    this.sceneManager.config.data.animationsAndEffectsEnabled
      ? (arg1.endTime ?? ((arg1.endTime = performance.now()), this.sceneManager.requestFrame()))
      : this.remove(arg1);
  }
  resume(arg1) {
    let result = this.effects.indexOf(arg1);
    return result === -1
      ? false
      : k4t(arg1, performance.now())
        ? (this.effects.splice(result, 1), false)
        : ((arg1.endTime = void 0), this.sceneManager.requestFrame(), true);
  }
  remove(arg1) {
    let result = this.effects.indexOf(arg1);
    result !== -1 && this.effects.splice(result, 1);
  }
  render(arg1) {
    let shaderEffect = this.shaderEffect;
    if (this.effects.length === 0 || shaderEffect == null) return;
    let result = performance.now(),
      zoom = this.sceneManager.camera.zoom,
      value = false;
    for (let value2 = this.effects.length - 1; value2 >= 0; value2--) {
      let value3 = this.effects[value2];
      value3.node.destroyed || k4t(value3, result)
        ? this.effects.splice(value2, 1)
        : this.isGlowVisible(value3.node, zoom) &&
          ((value ||= (arg1.saveLayer(this.layerPaint), true)),
          this.drawGlow(arg1, shaderEffect, value3, result));
    }
    value && (arg1.restore(), this.sceneManager.requestFrame());
  }
  isGlowVisible(arg1, arg2) {
    if (!this.sceneManager.isOnActivePage(arg1)) return false;
    let result = arg1.localBounds();
    if (result.width <= 0 || result.height <= 0) return false;
    let glowBounds = this.glowBounds;
    glowBounds.copyFrom(result);
    glowBounds.inflate(j4t(result.width, result.height, arg2) * vw);
    glowBounds.transform(arg1.getWorldMatrix());
    return this.sceneManager.camera.renderBounds.intersects(glowBounds);
  }
  drawGlow(arg1, arg2, arg3, arg4) {
    let node = arg3.node,
      camera = this.sceneManager.camera,
      zoom = camera.zoom,
      uniforms = this.uniforms,
      result = node.localBounds(),
      width = result.width,
      height = result.height,
      value = Math.min(width, height) * zoom,
      result2 = j4t(width, height, zoom),
      value2 = result2 * vw,
      cornerRadius = node.properties.resolved.cornerRadius,
      number = 0,
      number2 = 0,
      number3 = 0,
      number4 = 0;
    if (cornerRadius != null) {
      let result10 = p6(width, height, cornerRadius);
      number = result10[0];
      number2 = result10[1];
      number3 = result10[2];
      number4 = result10[3];
    }
    let result3 = Math.min(result2 * 1.5, Math.min(width, height) / 2),
      result4 = Math.max(number, Math.min(result3, width - number2, height - number4)),
      result5 = Math.max(number2, Math.min(result3, width - number, height - number3)),
      result6 = Math.max(number3, Math.min(result3, width - number4, height - number2)),
      result7 = Math.max(number4, Math.min(result3, width - number3, height - number)),
      result8 = oUe(width, height, number, number2, number3, number4),
      value3 = Math.max(0, arg4 - arg3.startTime) / 1e3,
      value4 = zoom * camera.pixelRatio,
      value5 = -1;
    arg3.endTime != null && (value5 = d3(0, (arg4 - arg3.endTime) / 1e3 / b4t, 1));
    uniforms[0] = result.x;
    uniforms[1] = result.y;
    uniforms[2] = result.x + width;
    uniforms[3] = result.y + height;
    uniforms[4] = number;
    uniforms[5] = number2;
    uniforms[6] = number3;
    uniforms[7] = number4;
    uniforms[8] = result4;
    uniforms[9] = result5;
    uniforms[10] = result6;
    uniforms[11] = result7;
    uniforms[12] = value4;
    uniforms[13] = result8;
    uniforms[14] = Math.min(Math.max(1, 1.6 * A4t(zoom)), value * 0.08) / zoom;
    uniforms[15] = m3(d3(0, value3 / y4t, 1));
    uniforms[16] = value3;
    uniforms[17] = result2;
    uniforms[18] = arg3.seed;
    uniforms[19] = 0.4 + 0.45 * A4t(zoom);
    uniforms[20] = value5;
    let result9 = arg2.makeShader(uniforms);
    this.paint.setShader(result9);
    arg1.save();
    arg1.concat(node.getWorldMatrix().toArray(this.matrix));
    arg1.drawRect4f(
      result.x - value2,
      result.y - value2,
      result.x + width + value2,
      result.y + height + value2,
      this.paint,
    );
    arg1.restore();
    this.paint.setShader(void 0);
    result9.delete();
  }
};
function k4t(arg1, arg2) {
  return arg1.endTime != null && (arg2 - arg1.endTime) / 1e3 >= b4t;
}

function A4t(arg1) {
  return d3(0.35, arg1 ** 0.5, 1);
}

function j4t(arg1, arg2, arg3) {
  let value = Math.min(arg1, arg2) * arg3;
  return Math.min(11 * A4t(arg3), value * 0.25) / arg3;
}

function yw(arg1) {
  let text = ``;
  for (let number = 0; number < arg1.length; number++) {
    number > 0 && (text += `, `);
    let result = u6(arg1[number]),
      result2 = XHe(result[0], result[1], result[2]);
    text += `float3(${result2[0]}, ${result2[1]}, ${result2[2]})`;
  }
  return text;
}

var M4t = 0.5333;
var N4t = 2048;
function P4t(arg1, arg2) {
  return Math.min(arg1, arg2) - 2 * M4t;
}

function F4t(arg1, arg2, arg3) {
  return Math.max(0, Math.min(arg1.refraction, 0.65 * P4t(arg2, arg3)));
}

function I4t(arg1, arg2, arg3) {
  return Math.max(0, Math.min(arg1.depth, 0.36 * P4t(arg2, arg3)));
}

function L4t(arg1, arg2) {
  return ((80 + 10 * d3(0, (P4t(arg1, arg2) - 96) / 96, 1)) * Math.PI) / 180;
}

function R4t(arg1, arg2) {
  let [value, value2, value3, value4] = arg2,
    result = Math.max(value, value2, value3),
    result2 = Math.min(value, value2, value3);
  if (((arg1[Y4t] = value4), result - result2 < 1e-4)) {
    let value7 = result * (1 - result);
    arg1[K4t] = 0.3125 - 0.0156 * value7;
    arg1.fill(1.1875 * result - 0.25 - 0.017 * value7, q4t, q4t + 3);
    arg1.fill(0, J4t, J4t + 3);
    return;
  }
  let value5 = 0.5 * (result + result2),
    value6 =
      value5 <= 0.5 ? 57 / 85 : Math.min(87 * value5 - 15, 105 - 57 * value5) / (85 * (1 - value5));
  arg1[K4t] = 0;
  for (let number = 0; number < 3; number++) {
    let value7 = arg2[number],
      result3 = d3(
        (-15 / 85) * value7,
        (45 / 85) * value5 + value6 * (value7 - value5),
        1 + (15 / 85) * (1 - value7),
      );
    arg1[q4t + number] = result3;
    arg1[J4t + number] = value7 - result3;
  }
}

function z4t(arg1, arg2, arg3) {
  let result = Math.max(arg3 - M4t, 0),
    value = arg2 > 0 ? d3(0, 1 - result / arg2, 1) : 0;
  return arg1 * (1 - Math.sqrt(1 - value * value));
}

function bw(arg1, arg2, arg3, arg4, arg5) {
  let value = Math.abs(arg1) - arg3 + arg5,
    value2 = Math.abs(arg2) - arg4 + arg5;
  return (
    arg5 - Math.hypot(Math.max(value, 0), Math.max(value2, 0)) - Math.min(Math.max(value, value2), 0)
  );
}

function B4t() {
  return `
  uniform shader blurred;
  uniform shader sdf;
  uniform float refraction;
  uniform float band;
  uniform float keyLobeCos;
  uniform float diffuseLobeCos;
  uniform float4 texelCenters;
  uniform float tintGain;
  uniform float3 tintBase;
  uniform float3 tintByLuma;
  uniform float tintAmount;

  const float MARGIN = ${M4t};
  const float3 LUMA = float3(0.2126, 0.7152, 0.0722);

  float bias(float u, float amount) {
    return amount * u / max(amount * u + (1.0 - amount) * (1.0 - u), 1e-5);
  }

  float lobe(float cosAngle, float cosSpread) {
    return clamp((cosAngle - cosSpread) / (1.0 - cosSpread), 0.0, 1.0);
  }

  float rimLight(float c, float depth) {
    float bevel = clamp(1.0 - 0.75 * depth, 0.0, 1.0);
    float key = depth < 1.0 ? bias(bevel * lobe(c, keyLobeCos), 0.5) : 0.0;
    float diffuse = clamp(1.0 - depth / 8.0, 0.0, 1.0);
    return key + bias(diffuse * lobe(c, diffuseLobeCos), 0.075);
  }

  float3 applyTint(float3 c) {
    float3 tinted = tintGain * c + tintBase + tintByLuma * dot(c, LUMA);
    return mix(c, clamp(tinted, 0.0, 1.0832), tintAmount);
  }

  float3 straight(half4 c) {
    return c.a > 0.0 ? float3(c.rgb) / float(c.a) : float3(0.0);
  }

  half4 main(float2 p) {
    float3 field = sdf.eval(p).rgb;
    float2 inward = normalize(float2(field.g, -field.b) + 1e-6);
    float2 normal = -inward;

    // NOTE(zaza): The SDF is constant beyond the outermost texel centers, so
    // we extrapolate the distance manually.
    float2 center = clamp(p, texelCenters.xy, texelCenters.zw);
    float d = field.r + dot(inward, p - center);
    float g = max(d - MARGIN, 0.0);
    float t = band > 0.0 ? clamp(1.0 - g / band, 0.0, 1.0) : 0.0;
    float offset = refraction * (1.0 - sqrt(1.0 - t * t));
    half4 s = blurred.eval(p + inward * offset);
    float3 c = straight(s);

    float edge = bias(lobe(abs(normal.x), cos(radians(75.0))), 0.4);
    float3 margin = applyTint(mix(c, c * (0.1 + 0.6 * c), edge));

    float luma = dot(c, LUMA);
    c = clamp(0.125 + 0.955 * luma + 1.06 * (c - luma), 0.0, 1.0);
    c = applyTint(c);

    float light = rimLight(normal.y, g) + rimLight(-normal.y, g);
    float3 gain = min(0.375 * (c + 0.58), 1.08 - c);
    c = clamp(c + light * gain, 0.0, 1.0);

    float inside = clamp((d - 0.5 * MARGIN) / MARGIN, 0.0, 1.0);
    return half4(mix(margin, c, inside) * s.a, s.a);
  }
`;
}

var V4t = 0;
var H4t = 1;
var U4t = 2;
var W4t = 3;
var G4t = 4;
var K4t = 8;
var q4t = 9;
var J4t = 12;
var Y4t = 15;
var X4t = 16;
var Z4t = class {
  constructor(arg1, arg2) {
    this.renderer = arg1;
    this.sceneManager = arg2;
    this.planScratch = new hw();
    this.canvasViewScratch = new gw();
    this.outputScratch = new Q4();
    this.sampledScratch = new Q4();
    this.sourceScratch = new Q4();
    this.mappedScratch = new Q4();
    this.readersScratch = new Q4();
    this.clipScratch = new Q4();
    this.inverseWorldScratch = new w6();
    this.uniformsScratch = new Float32Array(X4t);
    this.childrenScratch = [void 0, void 0];
    this.matrixScratch = new Float32Array([1, 0, 0, 0, 1, 0, 0, 0, 1]);
    let result = q.RuntimeEffect.Make(B4t());
    if (!result.effect) throw Error(`Failed to compile the glass shader: ${result.error}`);
    this.glassEffect = result.effect;
  }
  destroy() {
    this.glassEffect.delete();
  }
  image(arg1, arg2, arg3) {
    return this.mapWorld(arg1, arg2, arg3, false);
  }
  preimage(arg1, arg2, arg3) {
    return this.mapWorld(arg1, arg2, arg3, true);
  }
  mapWorld(arg1, arg2, arg3, arg4) {
    let worldMatrix = arg1.getWorldMatrix(),
      mappedScratch = this.mappedScratch;
    mappedScratch.copyFrom(arg3);
    mappedScratch.transform(this.inverseWorldScratch.copyFrom(worldMatrix).invert());
    arg4 ? this.localPreimage(arg1, arg2, mappedScratch) : this.localImage(arg1, arg2, mappedScratch);
    mappedScratch.transform(worldMatrix);
    return mappedScratch;
  }
  localImage(arg1, arg2, arg3) {
    let result = arg1.localBounds(),
      result2 = F4t(arg2, result.width, result.height),
      result3 = I4t(arg2, result.width, result.height),
      result4 = _6(g6(arg2.radius)),
      result5 = z4t(result2, result3, this.edgeDistanceLowerBound(arg1, arg3));
    arg3.inflate(1 + result5 + result4);
    let clipScratch = this.clipScratch;
    clipScratch.copyFrom(result);
    clipScratch.inflate(result4);
    arg3.clip(clipScratch);
  }
  localPreimage(arg1, arg2, arg3) {
    let result = arg1.localBounds(),
      result2 = F4t(arg2, result.width, result.height),
      result3 = I4t(arg2, result.width, result.height),
      result4 = _6(g6(arg2.radius)),
      readersScratch = this.readersScratch;
    readersScratch.copyFrom(arg3);
    readersScratch.inflate(result2 + 1 + result4);
    let result5 = z4t(result2, result3, this.edgeDistanceLowerBound(arg1, readersScratch));
    arg3.inflate(1 + result5 + result4);
    arg3.clip(result);
  }
  edgeDistanceLowerBound(arg1, arg2) {
    let result = arg1.shapePath();
    if (result == null) return 0;
    let result2 = result.isRRect(),
      number = 0;
    if (result2)
      for (let number2 = 4; number2 < 12; number2++) number = Math.max(number, result2[number2]);
    else result2 = result.isRect();
    let value, value2;
    if (result2) {
      if (
        ((value = (result2[2] - result2[0]) / 2),
        (value2 = (result2[3] - result2[1]) / 2),
        number > Math.min(value, value2))
      )
        return 0;
    } else {
      if (((result2 = result.isOval()), !result2)) return 0;
      number = Math.min(result2[2] - result2[0], result2[3] - result2[1]) / 2;
      value = number;
      value2 = number;
    }
    let value3 = (result2[0] + result2[2]) / 2,
      value4 = (result2[1] + result2[3]) / 2,
      value5 = arg2.minX - value3,
      value6 = arg2.minY - value4,
      value7 = arg2.maxX - value3,
      value8 = arg2.maxY - value4,
      result3 = Math.min(
        bw(value5, value6, value, value2, number),
        bw(value7, value6, value, value2, number),
        bw(value5, value8, value, value2, number),
        bw(value7, value8, value, value2, number),
      );
    return Math.max(0, result3 - 1);
  }
  draw(arg1, arg2, arg3, arg4) {
    let backgroundBlurRenderer = this.renderer.backgroundBlurRenderer;
    if (backgroundBlurRenderer.isRenderingBackdrop) return;
    let result = arg2.shapePath();
    if (result == null) return;
    let canvasViewScratch = this.canvasViewScratch;
    this.renderer.blurRenderer.readCanvasView(canvasViewScratch, arg1);
    let value = canvasViewScratch.deviceScale * this.renderer.effectRasterScale(arg4);
    if (value <= 0) return;
    let result2 = arg2.localBounds(),
      width = result2.width,
      height = result2.height,
      outputScratch = this.outputScratch;
    if (
      (outputScratch.copyFrom(result2),
      outputScratch.clip(canvasViewScratch.visibleBounds),
      outputScratch.minX >= outputScratch.maxX || outputScratch.minY >= outputScratch.maxY)
    )
      return;
    let result3 = F4t(arg3, width, height),
      result4 = I4t(arg3, width, height),
      result5 = g6(arg3.radius),
      sourceScratch = this.sourceScratch;
    sourceScratch.copyFrom(outputScratch);
    this.localImage(arg2, arg3, sourceScratch);
    let sampledScratch = this.sampledScratch;
    sampledScratch.copyFrom(sourceScratch);
    sampledScratch.inflate(-_6(result5));
    let result6 = arg2.getWorldMatrix().clone();
    result6.invert();
    let result7 = Math.min(value, N4t / Math.max(sourceScratch.width, sourceScratch.height)),
      planScratch = this.planScratch;
    this.renderer.blurRenderer.planSource(
      planScratch,
      result5,
      result7,
      sampledScratch,
      sourceScratch,
      -result6.tx,
      -result6.ty,
    );
    result6.translate(-planScratch.originX, -planScratch.originY);
    result6.scale(planScratch.scale, planScratch.scale);
    let result8 = backgroundBlurRenderer.renderSource(arg2, planScratch, result6, arg4);
    if (!result8) return;
    let value2;
    try {
      _w(result5, planScratch.scale) && (value2 = this.renderer.blurRenderer.blur(planScratch, result8));
      let sDF = this.sceneManager.sdfManager.getSDF(result, width, height);
      if (sDF == null) return;
      try {
        this.drawGlass(
          arg1,
          arg2,
          result,
          arg3,
          planScratch,
          result8,
          value2,
          sDF.value,
          result3,
          result4,
          L4t(width, height),
        );
      } finally {
        sDF.unref();
      }
    } finally {
      value2?.surface.delete();
      result8.surface.delete();
    }
  }
  drawGlass(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11) {
    let result = arg2.localBounds(),
      matrixScratch = this.matrixScratch;
    matrixScratch[0] = 1 / arg5.scale;
    matrixScratch[2] = arg5.originX;
    matrixScratch[4] = 1 / arg5.scale;
    matrixScratch[5] = arg5.originY;
    let value;
    if (arg7) value = this.renderer.blurRenderer.makeShader(arg5, arg7, 0, 0, [1, 1, 1, 1], 0);
    else {
      let result4 = arg6.surface.makeImageSnapshot();
      value = result4.makeShaderOptions(
        q.TileMode.Clamp,
        q.TileMode.Clamp,
        q.FilterMode.Linear,
        q.MipmapMode.None,
        matrixScratch,
      );
      result4.delete();
    }
    let value2 = result.width / arg8.width(),
      value3 = result.height / arg8.height();
    matrixScratch[0] = value2;
    matrixScratch[2] = 0;
    matrixScratch[4] = value3;
    matrixScratch[5] = 0;
    let result2 = arg8.makeShaderOptions(
        q.TileMode.Clamp,
        q.TileMode.Clamp,
        q.FilterMode.Linear,
        q.MipmapMode.None,
        matrixScratch,
      ),
      uniformsScratch = this.uniformsScratch;
    uniformsScratch[V4t] = arg9;
    uniformsScratch[H4t] = arg10;
    uniformsScratch[U4t] = Math.cos(arg11);
    uniformsScratch[W4t] = Math.cos(0.65 * arg11);
    uniformsScratch[G4t] = value2 / 2;
    uniformsScratch[5] = value3 / 2;
    uniformsScratch[6] = result.width - value2 / 2;
    uniformsScratch[7] = result.height - value3 / 2;
    R4t(uniformsScratch, u6(arg4.tint));
    let childrenScratch = this.childrenScratch;
    childrenScratch[0] = value;
    childrenScratch[1] = result2;
    let result3 = this.glassEffect.makeShaderWithChildren(uniformsScratch, childrenScratch);
    childrenScratch[0] = void 0;
    childrenScratch[1] = void 0;
    value.delete();
    result2.delete();
    let paint = new q.Paint();
    paint.setAntiAlias(true);
    this.renderer.backgroundBlurRenderer.backdropIsSolid() ||
      (paint.setBlendMode(q.BlendMode.DstOut),
      arg1.drawPath(arg3, paint),
      paint.setBlendMode(q.BlendMode.Plus));
    paint.setShader(result3);
    arg1.drawPath(arg3, paint);
    paint.delete();
    result3.delete();
  }
};
function Q4t(arg1, arg2, arg3) {
  return q.Shader.MakeLinearGradient([-1, 0], [1, 0], arg1, arg2, q.TileMode.Clamp, arg3, 1);
}

function $4t(arg1, arg2, arg3) {
  return q.Shader.MakeRadialGradient([0, 0], 1, arg1, arg2, q.TileMode.Clamp, arg3, 1);
}

function e3t(arg1, arg2, arg3) {
  return q.Shader.MakeSweepGradient(0, 0, arg1, arg2, q.TileMode.Clamp, arg3, 1);
}

function t3t(arg1, arg2, arg3) {
  let value = arg2[0] - arg1[0],
    value2 = arg2[1] - arg1[1],
    value3 = arg3[0] - arg1[0] || 1e-6,
    value4 = arg3[1] - arg1[1] || 1e-6;
  return [value, value3, 0, arg1[0], value2, value4, 0, arg1[1], 0, 0, 1, 0, 0, 0, 0, 1];
}

function n3t(arg1) {
  let result = arg1.stops.toSorted((arg12, arg2) => arg12.position - arg2.position),
    value = new Float32Array(result.length * 4),
    items = [];
  for (let number = 0; number < result.length; number++) {
    let value2 = result[number],
      result2 = u6(value2.color);
    value[number * 4 + 0] = result2[0];
    value[number * 4 + 1] = result2[1];
    value[number * 4 + 2] = result2[2];
    value[number * 4 + 3] = result2[3];
    items.push(value2.position);
  }
  return {
    colors: value,
    positions: items,
  };
}

function r3t(arg1, arg2, arg3) {
  let { colors, positions } = n3t(arg1),
    { start, end, ellipsePoint } = I6(arg1, arg2, arg3),
    result = t3t(start, end, ellipsePoint),
    type = arg1.type;
  switch (type) {
    case T6.LinearGradient:
      return Q4t(colors, positions, result);
    case T6.RadialGradient:
      return $4t(colors, positions, result);
    case T6.AngularGradient:
      return e3t(colors, positions, result);
    default:
      throw Error(`Missing gradient type in Skia renderer: ${type}`);
  }
}

var i3t = class {
  constructor(arg1, arg2) {
    this.canvas = arg1;
    this.destination = arg2;
    this.target = void 0;
    this.targetBounds = new Q4();
    this.targetWorldBounds = new Q4();
    this.contentBounds = new Q4();
    this.plan = new hw();
    this.saveCount = 0;
    this.opacity = 1;
  }
};
var a3t = class {
  constructor(arg1) {
    this.renderer = arg1;
    this.scopes = [];
    this.scopeDepth = 0;
    this.outputBoundsScratch = new Q4();
    this.sourceBoundsScratch = new Q4();
    this.canvasViewScratch = new gw();
  }
  draw(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    arg3 > 0 && arg7 && arg7.node !== arg2 && arg7.node.isDescendandOf(arg2) && (arg3 = 0);
    let result = this.beginBlur(arg1, arg2.getVisualLocalBounds(), arg3, mw.Decal, arg6),
      value = arg4,
      value2 = arg5;
    result.target &&
      (result.targetWorldBounds.copyFrom(result.targetBounds),
      result.targetWorldBounds.transform(arg2.getWorldMatrix()),
      (value = result.targetWorldBounds),
      (value2 = result.plan.scale));
    try {
      return arg2.renderShadowsAndContent(this.renderer, result.canvas, value, value2, arg6, arg7);
    } finally {
      this.endBlur();
    }
  }
  beginBlur(arg1, arg2, arg3, arg4, arg5) {
    this.scopes.length <= this.scopeDepth && this.scopes.push(new i3t(arg1, arg1));
    let value = this.scopes[this.scopeDepth];
    if (
      ((this.scopeDepth += 1),
      (value.canvas = arg1),
      (value.destination = arg1),
      (value.target = void 0),
      arg5 !== Ow.Prefetch && arg3 > 0)
    ) {
      let canvasViewScratch = this.canvasViewScratch;
      this.renderer.blurRenderer.readCanvasView(canvasViewScratch, arg1);
      let value2 = canvasViewScratch.deviceScale * this.renderer.effectRasterScale(arg5),
        outputBoundsScratch = this.outputBoundsScratch;
      if (
        (outputBoundsScratch.copyFrom(arg2),
        outputBoundsScratch.clip(canvasViewScratch.visibleBounds),
        _w(arg3, value2) &&
          outputBoundsScratch.minX < outputBoundsScratch.maxX &&
          outputBoundsScratch.minY < outputBoundsScratch.maxY)
      ) {
        value.contentBounds.copyFrom(arg2);
        let sourceBoundsScratch = this.sourceBoundsScratch;
        sourceBoundsScratch.copyFrom(outputBoundsScratch);
        sourceBoundsScratch.inflate(_6(arg3));
        sourceBoundsScratch.clip(arg2);
        let plan = value.plan;
        switch (
          (this.renderer.blurRenderer.planSource(
            plan,
            arg3,
            value2,
            outputBoundsScratch,
            sourceBoundsScratch,
            0,
            0,
          ),
          (plan.tileMode = arg4),
          arg4)
        ) {
          case mw.Decal:
            break;
          case mw.Clamp: {
            let scale = plan.scale,
              result2 = Math.ceil((arg2.minX - plan.originX) * scale),
              result3 = Math.ceil((arg2.minY - plan.originY) * scale),
              result4 = Math.floor((arg2.maxX - plan.originX) * scale),
              result5 = Math.floor((arg2.maxY - plan.originY) * scale);
            result4 <= result2 &&
              ((result2 = Math.floor(((arg2.minX + arg2.maxX) / 2 - plan.originX) * scale)),
              (result4 = result2 + 1));
            result5 <= result3 &&
              ((result3 = Math.floor(((arg2.minY + arg2.maxY) / 2 - plan.originY) * scale)),
              (result5 = result3 + 1));
            plan.clampTexels.set(
              Math.max(0, result2),
              Math.max(0, result3),
              Math.min(plan.width, result4),
              Math.min(plan.height, result5),
            );
            break;
          }
          default:
            throw Error(`Unhandled blur tile mode: ${arg4}`);
        }
        let result = this.renderer.blurRenderer.createSource(plan, arg5);
        if (result) {
          let canvas = result.surface.getCanvas();
          value.saveCount = canvas.save();
          canvas.clipRect([0, 0, plan.width, plan.height], q.ClipOp.Intersect, false);
          canvas.scale(plan.scale, plan.scale);
          canvas.translate(-plan.originX, -plan.originY);
          value.targetBounds.setXYWH(
            plan.originX,
            plan.originY,
            plan.width / plan.scale,
            plan.height / plan.scale,
          );
          value.canvas = canvas;
          value.target = result;
          value.opacity = this.renderer.inheritedOpacity;
          this.renderer.inheritedOpacity = 1;
        }
      }
    }
    return value;
  }
  endBlur() {
    --this.scopeDepth;
    let value = this.scopes[this.scopeDepth],
      target = value.target;
    if (target) {
      value.canvas.restoreToCount(value.saveCount);
      value.target = void 0;
      this.renderer.inheritedOpacity = value.opacity;
      let result = this.renderer.blurRenderer.blur(value.plan, target);
      if ((target.surface.delete(), result)) {
        switch (value.plan.tileMode) {
          case mw.Decal:
            this.renderer.blurRenderer.draw(
              value.destination,
              value.plan,
              result,
              q.BlendMode.SrcOver,
              value.opacity,
            );
            break;
          case mw.Clamp: {
            let contentBounds = value.contentBounds;
            value.destination.save();
            value.destination.clipRect(
              [contentBounds.minX, contentBounds.minY, contentBounds.maxX, contentBounds.maxY],
              q.ClipOp.Intersect,
              true,
            );
            this.renderer.blurRenderer.draw(
              value.destination,
              value.plan,
              result,
              q.BlendMode.SrcOver,
              value.opacity,
            );
            value.destination.restore();
            break;
          }
          default: {
            let tileMode = value.plan.tileMode;
            throw Error(`Unhandled blur tile mode: ${tileMode}`);
          }
        }
        result.surface.delete();
      }
    }
  }
};
function o3t(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = arg4 - 1,
    value2 = arg5 - 1,
    value3 = value * arg1 + 1,
    value4 = value2 * arg1 + 1,
    value5 = value3 * value4,
    value6 = new Float32Array(value5 * 2),
    value7 = new Uint32Array(value5),
    result = arg6.map((item) => a6(item.color));
  for (let number = 0; number < value2; number++)
    for (let number2 = 0; number2 < value; number2++) {
      let value8 = number * arg4 + number2,
        value9 = number * arg4 + number2 + 1,
        value10 = (number + 1) * arg4 + number2,
        value11 = (number + 1) * arg4 + number2 + 1,
        value12 = arg6[value8],
        value13 = arg6[value9],
        value14 = arg6[value10],
        value15 = arg6[value11],
        value16 = result[value8],
        value17 = result[value9],
        value18 = result[value10],
        value19 = result[value11],
        value20 = value12.position[0],
        value21 = value12.position[1],
        value22 = value13.position[0],
        value23 = value13.position[1],
        value24 = value14.position[0],
        value25 = value14.position[1],
        value26 = value15.position[0],
        value27 = value15.position[1],
        value28 = value20 + value12.rightHandle[0],
        value29 = value21 + value12.rightHandle[1],
        value30 = value22 + value13.leftHandle[0],
        value31 = value23 + value13.leftHandle[1],
        value32 = value24 + value14.rightHandle[0],
        value33 = value25 + value14.rightHandle[1],
        value34 = value26 + value15.leftHandle[0],
        value35 = value27 + value15.leftHandle[1],
        value36 = value20 + value12.bottomHandle[0],
        value37 = value21 + value12.bottomHandle[1],
        value38 = value24 + value14.topHandle[0],
        value39 = value25 + value14.topHandle[1],
        value40 = value22 + value13.bottomHandle[0],
        value41 = value23 + value13.bottomHandle[1],
        value42 = value26 + value15.topHandle[0],
        value43 = value27 + value15.topHandle[1],
        value44 = value28 + value36 - value20,
        value45 = value29 + value37 - value21,
        value46 = value30 + value40 - value22,
        value47 = value31 + value41 - value23,
        value48 = value32 + value38 - value24,
        value49 = value33 + value39 - value25,
        value50 = value34 + value42 - value26,
        value51 = value35 + value43 - value27;
      for (let number3 = 0; number3 <= arg1; number3++)
        for (let number4 = 0; number4 <= arg1; number4++) {
          if ((number2 > 0 && number4 === 0) || (number > 0 && number3 === 0)) continue;
          let value52 = number3 / arg1,
            value53 = number4 / arg1,
            result2 = lVe(
              value20,
              value28,
              value30,
              value22,
              value36,
              value44,
              value46,
              value40,
              value38,
              value48,
              value50,
              value42,
              value24,
              value32,
              value34,
              value26,
              value52,
              value53,
            ),
            result3 = lVe(
              value21,
              value29,
              value31,
              value23,
              value37,
              value45,
              value47,
              value41,
              value39,
              value49,
              value51,
              value43,
              value25,
              value33,
              value35,
              value27,
              value52,
              value53,
            ),
            value54 = number2 * arg1 + number4,
            value55 = (number * arg1 + number3) * value3 + value54,
            result4 = ZBe(value52),
            result5 = ZBe(value53),
            value56 = 1 - result4,
            value57 = 1 - result5,
            value58 = value56 * value57,
            value59 = value56 * result5,
            value60 = result4 * value57,
            value61 = result4 * result5,
            value62 =
              value58 * ((value16 >>> 24) & 255) +
              value59 * ((value17 >>> 24) & 255) +
              value60 * ((value18 >>> 24) & 255) +
              value61 * ((value19 >>> 24) & 255),
            value63 =
              value58 * ((value16 >>> 16) & 255) +
              value59 * ((value17 >>> 16) & 255) +
              value60 * ((value18 >>> 16) & 255) +
              value61 * ((value19 >>> 16) & 255),
            value64 =
              value58 * ((value16 >>> 8) & 255) +
              value59 * ((value17 >>> 8) & 255) +
              value60 * ((value18 >>> 8) & 255) +
              value61 * ((value19 >>> 8) & 255),
            value65 =
              value58 * ((value16 >>> 0) & 255) +
              value59 * ((value17 >>> 0) & 255) +
              value60 * ((value18 >>> 0) & 255) +
              value61 * ((value19 >>> 0) & 255);
          value6[value55 * 2 + 0] = result2 * arg2;
          value6[value55 * 2 + 1] = result3 * arg3;
          value7[value55] = ((value65 << 24) | (value62 << 16) | (value63 << 8) | value64) >>> 0;
        }
    }
  let items = [];
  for (let number = 0; number < value4 - 1; number++) {
    number > 0 && items.push(number * value3);
    for (let number2 = 0; number2 < value3; number2++) {
      let value8 = number * value3 + number2,
        value9 = value8 + value3;
      items.push(value8, value9);
    }
    number < value4 - 2 && items.push((number + 1) * value3 + (value3 - 1));
  }
  return q.Vertices.MakeVertices(q.VertexMode.TrianglesStrip, value6, void 0, value7, items);
}

function s3t(arg1, arg2, arg3) {
  let effects = arg3.properties.resolved.effects;
  if (effects == null) return;
  let silhouetteLocalBounds = arg3.getSilhouetteLocalBounds(),
    result = arg1.silhouetteRenderer.silhouetteIsOpaque(arg3),
    paint = new q.Paint(),
    paint2 = new q.Paint();
  paint2.setAntiAlias(true);
  for (let value of effects) {
    if (value.type !== v6.DropShadow || !value.enabled) continue;
    let result2 = u6(value.color);
    if (result2[3] <= 0) continue;
    let result3 = g6(value.radius),
      value2 = result3 * 3,
      items = [
        silhouetteLocalBounds.minX + Math.min(0, value.offsetX) - value2,
        silhouetteLocalBounds.minY + Math.min(0, value.offsetY) - value2,
        silhouetteLocalBounds.maxX + Math.max(0, value.offsetX) + value2,
        silhouetteLocalBounds.maxY + Math.max(0, value.offsetY) + value2,
      ],
      result4 = q.ImageFilter.MakeDropShadowOnly(
        value.offsetX,
        value.offsetY,
        result3,
        result3,
        result2,
        void 0,
      );
    if (!result) {
      let value3 = result4;
      result4 = q.ImageFilter.MakeBlend(q.BlendMode.DstOut, value3, void 0);
      value3.delete();
    }
    paint.setBlendMode(value.blendMode ? f6(value.blendMode) : q.BlendMode.SrcOver);
    paint.setImageFilter(result4);
    arg2.saveLayer(paint, items);
    arg1.silhouetteRenderer.draw(arg2, arg3, Ex.Full, paint2);
    arg2.restore();
    result4.delete();
  }
  paint.delete();
  paint2.delete();
}

function c3t(arg1, arg2, arg3) {
  let effects = arg3.properties.resolved.effects;
  if (effects == null) return;
  let silhouetteLocalBounds = arg3.getSilhouetteLocalBounds(),
    items = [
      silhouetteLocalBounds.minX,
      silhouetteLocalBounds.minY,
      silhouetteLocalBounds.maxX,
      silhouetteLocalBounds.maxY,
    ],
    paint = new q.Paint(),
    paint2 = new q.Paint();
  paint2.setBlendMode(q.BlendMode.DstOut);
  let paint3 = new q.Paint();
  paint3.setAntiAlias(true);
  for (let value of effects) {
    if (value.type !== v6.InnerShadow || !value.enabled) continue;
    let result = u6(value.color);
    if (result[3] <= 0) continue;
    let result2 = g6(value.radius);
    paint.setBlendMode(value.blendMode ? f6(value.blendMode) : q.BlendMode.SrcOver);
    paint.setColorComponents(0, 0, 0, result[3]);
    arg2.saveLayer(paint, items);
    paint3.setColorComponents(result[0], result[1], result[2], 1);
    arg1.silhouetteRenderer.draw(arg2, arg3, Ex.Interior, paint3);
    let result3 = q.ImageFilter.MakeDropShadowOnly(
      value.offsetX,
      value.offsetY,
      result2,
      result2,
      [0, 0, 0, 1],
      void 0,
    );
    paint2.setImageFilter(result3);
    arg2.saveLayer(paint2, items);
    arg1.silhouetteRenderer.draw(arg2, arg3, Ex.Interior, paint3);
    arg2.restore();
    arg2.restore();
    result3.delete();
  }
  paint.delete();
  paint2.delete();
  paint3.delete();
}

var l3t = class {
  constructor(arg1) {
    this.renderer = arg1;
    this.blurPlanScratch = new hw();
    this.blurCanvasViewScratch = new gw();
    this.blurVisibleBoundsScratch = new Q4();
    this.blurOutputBoundsScratch = new Q4();
    this.blurSourceBoundsScratch = new Q4();
    this.analyticShapeScratch = new Float32Array(12);
    this.paint = new q.Paint();
    this.silhouettePaint = new q.Paint();
    this.layerPaint = new q.Paint();
    this.erasePaint = new q.Paint();
    this.silhouettePaint.setAntiAlias(true);
    this.erasePaint.setAntiAlias(true);
    this.erasePaint.setBlendMode(q.BlendMode.DstOut);
    this.erasePaint.setColorComponents(0, 0, 0, 1);
  }
  drawDropShadows(arg1, arg2, arg3, arg4) {
    let effects = arg2.properties.resolved.effects;
    if (effects == null || arg4 === Ow.Prefetch) return;
    let value = false;
    for (let value3 of effects)
      if (value3.type === v6.DropShadow && value3.enabled) {
        value = true;
        break;
      }
    if (!value) return;
    if (!this.renderer.usesGpuEffects(arg4)) {
      s3t(this.renderer, arg1, arg2);
      return;
    }
    let value2 = !this.renderer.silhouetteRenderer.silhouetteIsOpaque(arg2);
    this.renderer.analyticShadowRenderer.isAvailable() &&
    arg2.silhouetteAsAnalyticShape(Ex.Full, this.analyticShapeScratch)
      ? this.drawAnalyticDropShadows(arg1, effects, value2, arg3)
      : this.drawRasterizedDropShadows(arg1, arg2, effects, value2, arg3);
  }
  drawInnerShadows(arg1, arg2, arg3, arg4) {
    let effects = arg2.properties.resolved.effects;
    if (effects == null || arg4 === Ow.Prefetch) return;
    let value = false;
    for (let value2 of effects)
      if (value2.type === v6.InnerShadow && value2.enabled) {
        value = true;
        break;
      }
    value &&
      (this.renderer.usesGpuEffects(arg4)
        ? this.renderer.analyticShadowRenderer.isAvailable() &&
          arg2.silhouetteAsAnalyticShape(Ex.Interior, this.analyticShapeScratch)
          ? this.drawAnalyticInnerShadows(arg1, effects, arg3)
          : this.drawRasterizedInnerShadows(arg1, arg2, effects, arg3)
        : c3t(this.renderer, arg1, arg2));
  }
  destroy() {
    this.paint.delete();
    this.silhouettePaint.delete();
    this.layerPaint.delete();
    this.erasePaint.delete();
  }
  drawAnalyticDropShadows(arg1, arg2, arg3, arg4) {
    for (let value of arg2) {
      if (value.type !== v6.DropShadow || !value.enabled) continue;
      let result = u6(value.color);
      if (result[3] <= 0) continue;
      let result2 = g6(value.radius);
      this.renderer.analyticShadowRenderer.drawDropShadow(
        arg1,
        this.analyticShapeScratch,
        value.offsetX,
        value.offsetY,
        _w(result2, arg4) ? result2 : 0,
        result,
        value.blendMode ? f6(value.blendMode) : q.BlendMode.SrcOver,
        arg3,
        arg4,
      );
    }
  }
  drawAnalyticInnerShadows(arg1, arg2, arg3) {
    for (let value of arg2) {
      if (value.type !== v6.InnerShadow || !value.enabled) continue;
      let result = u6(value.color);
      if (result[3] <= 0) continue;
      let result2 = g6(value.radius),
        result3 = _w(result2, arg3);
      (result3 || value.offsetX !== 0 || value.offsetY !== 0) &&
        this.renderer.analyticShadowRenderer.drawInnerShadow(
          arg1,
          this.analyticShapeScratch,
          value.offsetX,
          value.offsetY,
          result3 ? result2 : 0,
          result,
          value.blendMode ? f6(value.blendMode) : q.BlendMode.SrcOver,
          arg3,
        );
    }
  }
  drawRasterizedDropShadows(arg1, arg2, arg3, arg4, arg5) {
    let silhouetteLocalBounds = arg2.getSilhouetteLocalBounds(),
      value = false;
    if (arg4) {
      value = true;
      let minX = silhouetteLocalBounds.minX,
        minY = silhouetteLocalBounds.minY,
        maxX = silhouetteLocalBounds.maxX,
        maxY = silhouetteLocalBounds.maxY;
      for (let value2 of arg3)
        if (value2.type === v6.DropShadow && value2.enabled) {
          value2.blendMode != null && value2.blendMode !== `normal` && (value = false);
          let value3 = g6(value2.radius) * 3 + 1;
          minX = Math.min(minX, silhouetteLocalBounds.minX + value2.offsetX - value3);
          minY = Math.min(minY, silhouetteLocalBounds.minY + value2.offsetY - value3);
          maxX = Math.max(maxX, silhouetteLocalBounds.maxX + value2.offsetX + value3);
          maxY = Math.max(maxY, silhouetteLocalBounds.maxY + value2.offsetY + value3);
        }
      value &&
        (this.layerPaint.setColorComponents(0, 0, 0, 1),
        this.layerPaint.setBlendMode(q.BlendMode.SrcOver),
        arg1.saveLayer(this.layerPaint, [minX, minY, maxX, maxY]));
    }
    for (let value2 of arg3) {
      if (value2.type !== v6.DropShadow || !value2.enabled) continue;
      let result = u6(value2.color);
      if (result[3] <= 0) continue;
      let result2 = g6(value2.radius),
        value3 = value2.blendMode ? f6(value2.blendMode) : q.BlendMode.SrcOver,
        value4 = arg4 && !value;
      if (value4) {
        let value5 = result2 * 3 + 1;
        this.layerPaint.setColorComponents(0, 0, 0, 1);
        this.layerPaint.setBlendMode(value3);
        arg1.saveLayer(this.layerPaint, [
          silhouetteLocalBounds.minX + value2.offsetX - value5,
          silhouetteLocalBounds.minY + value2.offsetY - value5,
          silhouetteLocalBounds.maxX + value2.offsetX + value5,
          silhouetteLocalBounds.maxY + value2.offsetY + value5,
        ]);
        value3 = q.BlendMode.SrcOver;
      }
      if (_w(result2, arg5))
        this.drawBlurredDropShadow(
          arg1,
          arg2,
          Ex.Full,
          result2,
          value2.offsetX,
          value2.offsetY,
          result,
          value3,
        );
      else {
        let paint = this.paint;
        paint.setAntiAlias(true);
        paint.setColor(result);
        paint.setBlendMode(value3);
        arg1.save();
        arg1.translate(value2.offsetX, value2.offsetY);
        this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Full, paint);
        arg1.restore();
      }
      value4 &&
        (this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Full, this.erasePaint), arg1.restore());
    }
    value &&
      (this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Full, this.erasePaint), arg1.restore());
  }
  drawRasterizedInnerShadows(arg1, arg2, arg3, arg4) {
    let value = !this.renderer.silhouetteRenderer.describe(arg2).childrenIncluded;
    for (let value2 of arg3) {
      if (value2.type !== v6.InnerShadow || !value2.enabled) continue;
      let result = u6(value2.color);
      if (result[3] <= 0) continue;
      let result2 = g6(value2.radius),
        result3 = _w(result2, arg4);
      if (!result3 && value2.offsetX === 0 && value2.offsetY === 0) continue;
      let value3 = value2.blendMode ? f6(value2.blendMode) : q.BlendMode.SrcOver;
      result3 && value
        ? this.drawBlurredInnerShadow(
            arg1,
            arg2,
            result2,
            value2.offsetX,
            value2.offsetY,
            result,
            value3,
          )
        : this.drawInnerShadowLayer(
            arg1,
            arg2,
            result3 ? result2 : 0,
            value2.offsetX,
            value2.offsetY,
            result,
            value3,
          );
    }
  }
  drawBlurredDropShadow(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    let blurCanvasViewScratch = this.blurCanvasViewScratch;
    this.renderer.blurRenderer.readCanvasView(blurCanvasViewScratch, arg1);
    let deviceScale = blurCanvasViewScratch.deviceScale;
    if (deviceScale <= 0) return;
    let blurVisibleBoundsScratch = this.blurVisibleBoundsScratch;
    blurVisibleBoundsScratch.copyFrom(blurCanvasViewScratch.visibleBounds);
    blurVisibleBoundsScratch.translate(-arg5, -arg6);
    let silhouetteLocalBounds = arg2.getSilhouetteLocalBounds(),
      blurOutputBoundsScratch = this.blurOutputBoundsScratch;
    if (
      (blurOutputBoundsScratch.copyFrom(silhouetteLocalBounds),
      blurOutputBoundsScratch.inflate(arg4 * 3),
      blurOutputBoundsScratch.clip(blurVisibleBoundsScratch),
      blurOutputBoundsScratch.minX >= blurOutputBoundsScratch.maxX ||
        blurOutputBoundsScratch.minY >= blurOutputBoundsScratch.maxY)
    )
      return;
    let blurSourceBoundsScratch = this.blurSourceBoundsScratch;
    if (
      (blurSourceBoundsScratch.copyFrom(blurOutputBoundsScratch),
      blurSourceBoundsScratch.inflate(arg4 * 3),
      blurSourceBoundsScratch.clip(silhouetteLocalBounds),
      blurSourceBoundsScratch.minX >= blurSourceBoundsScratch.maxX ||
        blurSourceBoundsScratch.minY >= blurSourceBoundsScratch.maxY)
    )
      return;
    let blurPlanScratch = this.blurPlanScratch,
      result = this.blurSilhouette(
        blurPlanScratch,
        arg2,
        arg3,
        arg4,
        deviceScale,
        blurOutputBoundsScratch,
        blurSourceBoundsScratch,
      );
    if (!result) return;
    let result2 = this.renderer.blurRenderer.makeShader(blurPlanScratch, result, arg5, arg6, arg7, 0),
      paint = this.paint;
    paint.setAntiAlias(false);
    paint.setColorComponents(1, 1, 1, 1);
    paint.setBlendMode(arg8);
    paint.setShader(result2);
    this.renderer.blurRenderer.drawOutput(arg1, blurPlanScratch, arg5, arg6, paint);
    paint.setShader(void 0);
    result2.delete();
    result.surface.delete();
  }
  drawBlurredInnerShadow(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let blurCanvasViewScratch = this.blurCanvasViewScratch;
    this.renderer.blurRenderer.readCanvasView(blurCanvasViewScratch, arg1);
    let deviceScale = blurCanvasViewScratch.deviceScale;
    if (deviceScale <= 0) return;
    let blurVisibleBoundsScratch = this.blurVisibleBoundsScratch;
    blurVisibleBoundsScratch.copyFrom(blurCanvasViewScratch.visibleBounds);
    blurVisibleBoundsScratch.translate(-arg4, -arg5);
    let silhouetteLocalBounds = arg2.getSilhouetteLocalBounds(),
      blurOutputBoundsScratch = this.blurOutputBoundsScratch;
    if (
      (blurOutputBoundsScratch.copyFrom(silhouetteLocalBounds),
      blurOutputBoundsScratch.translate(-arg4, -arg5),
      blurOutputBoundsScratch.clip(blurVisibleBoundsScratch),
      blurOutputBoundsScratch.minX >= blurOutputBoundsScratch.maxX ||
        blurOutputBoundsScratch.minY >= blurOutputBoundsScratch.maxY)
    )
      return;
    let blurSourceBoundsScratch = this.blurSourceBoundsScratch;
    blurSourceBoundsScratch.copyFrom(blurOutputBoundsScratch);
    blurSourceBoundsScratch.inflate(arg3 * 3);
    blurSourceBoundsScratch.clip(silhouetteLocalBounds);
    let paint = this.paint;
    if (
      (paint.setAntiAlias(true),
      paint.setBlendMode(arg7),
      blurSourceBoundsScratch.minX >= blurSourceBoundsScratch.maxX ||
        blurSourceBoundsScratch.minY >= blurSourceBoundsScratch.maxY)
    ) {
      paint.setColor(arg6);
      this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Interior, paint);
      return;
    }
    let blurPlanScratch = this.blurPlanScratch,
      result = this.blurSilhouette(
        blurPlanScratch,
        arg2,
        Ex.Interior,
        arg3,
        deviceScale,
        blurOutputBoundsScratch,
        blurSourceBoundsScratch,
      );
    if (!result) return;
    let result2 = this.renderer.blurRenderer.makeShader(blurPlanScratch, result, arg4, arg5, arg6, 1);
    paint.setColorComponents(1, 1, 1, 1);
    paint.setShader(result2);
    this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Interior, paint);
    paint.setShader(void 0);
    result2.delete();
    result.surface.delete();
  }
  drawInnerShadowLayer(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let silhouetteLocalBounds = arg2.getSilhouetteLocalBounds();
    this.layerPaint.setBlendMode(arg7);
    this.layerPaint.setColorComponents(0, 0, 0, arg6[3]);
    arg1.saveLayer(this.layerPaint, [
      silhouetteLocalBounds.minX,
      silhouetteLocalBounds.minY,
      silhouetteLocalBounds.maxX,
      silhouetteLocalBounds.maxY,
    ]);
    this.silhouettePaint.setColorComponents(arg6[0], arg6[1], arg6[2], 1);
    this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Interior, this.silhouettePaint);
    arg3 > 0
      ? this.drawBlurredDropShadow(
          arg1,
          arg2,
          Ex.Interior,
          arg3,
          arg4,
          arg5,
          [0, 0, 0, 1],
          q.BlendMode.DstOut,
        )
      : (arg1.translate(arg4, arg5),
        this.renderer.silhouetteRenderer.draw(arg1, arg2, Ex.Interior, this.erasePaint));
    arg1.restore();
  }
  blurSilhouette(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    this.renderer.blurRenderer.planSource(arg1, arg4, arg5, arg6, arg7, 0, 0);
    let result = pw(this.renderer, arg1.width, arg1.height, fw.GpuMultisampled);
    if (!result) return;
    let canvas = result.surface.getCanvas();
    canvas.clipRect([0, 0, arg1.width, arg1.height], q.ClipOp.Intersect, false);
    canvas.scale(arg1.scale, arg1.scale);
    canvas.translate(-arg1.originX, -arg1.originY);
    this.silhouettePaint.setColorComponents(1, 1, 1, 1);
    this.renderer.silhouetteRenderer.draw(canvas, arg2, arg3, this.silhouettePaint);
    let result2 = this.renderer.blurRenderer.blur(arg1, result);
    result.surface.delete();
    return result2;
  }
};
var u3t = 1024;
var xw = 0.001;
var d3t = class {
  constructor(arg1) {
    this.grContext = arg1;
    this.sdfInitEffect = void 0;
    this.sdfJumpEffect = void 0;
    this.sdfDistanceEffect = void 0;
    this.sdfGradientEffect = void 0;
    this.sdfRRectEffect = void 0;
    this.sdfEllipseEffect = void 0;
  }
  destroy() {
    this.sdfInitEffect?.delete();
    this.sdfJumpEffect?.delete();
    this.sdfDistanceEffect?.delete();
    this.sdfGradientEffect?.delete();
    this.sdfRRectEffect?.delete();
    this.sdfEllipseEffect?.delete();
  }
  generateSDF(arg1, arg2, arg3, arg4, arg5) {
    if (arg2 !== 0 && arg3 !== 0 && arg4 !== 0)
      return this.grContext
        ? this.generateSDFGPU(this.grContext, arg1, arg2, arg3, arg4, arg5)
        : this.generateSDFSoftware(arg1, arg2, arg3, arg4, arg5);
  }
  generateSDFFromImage(arg1, arg2, arg3) {
    if (arg2 === 0 || arg3 === 0) return;
    let { sdfWidth, sdfHeight, sdfScale } = h3t(arg2, arg3, arg1.width() / arg2);
    return this.generateSDFFromAlpha(arg1, sdfWidth, sdfHeight, sdfScale);
  }
  generateSDFFromAlpha(arg1, arg2, arg3, arg4) {
    if (this.grContext) return this.generateSDFFromAlphaGPU(this.grContext, arg1, arg2, arg3, arg4);
    {
      let result = this.generateSDFFromAlphaSoftware(arg1, arg2, arg3, arg4);
      return result && m3t(result, arg2, arg3);
    }
  }
  generateSDFGPU(arg1, arg2, arg3, arg4, arg5, arg6) {
    let { sdfWidth, sdfHeight, sdfScale } = h3t(arg3, arg4, arg5),
      value;
    if (!arg6) {
      let value2 = arg3 / sdfWidth,
        value3 = arg4 / sdfHeight,
        result2 = arg2.isRect(),
        value4 = result2
          ? [result2[0], result2[1], result2[2], result2[3], 0, 0, 0, 0, 0, 0, 0, 0]
          : arg2.isRRect(),
        value5 = value4 ? void 0 : arg2.isOval();
      value4 &&
      f3(value4[4], value4[5], xw) &&
      f3(value4[6], value4[7], xw) &&
      f3(value4[8], value4[9], xw) &&
      f3(value4[10], value4[11], xw)
        ? ((this.sdfRRectEffect ??= q.RuntimeEffect.Make(`
  uniform float4 rect;
  uniform float4 radii;
  uniform float2 texelSize;

  half4 main(float2 p) {
    float2 q0 = p * texelSize - (rect.xy + rect.zw) * 0.5;
    float2 b = (rect.zw - rect.xy) * 0.5;
    float r = q0.x < 0.0
      ? (q0.y < 0.0 ? radii.x : radii.w)
      : (q0.y < 0.0 ? radii.y : radii.z);
    float2 q = abs(q0) - b + r;
    float d;
    float2 u;
    if (q.x > 0.0 && q.y > 0.0) {
      float len = length(q);
      d = r - len;
      u = q / len;
    } else {
      d = r - max(q.x, q.y);
      u = q.x > q.y ? float2(1.0, 0.0) : float2(0.0, 1.0);
    }
    float2 g = -sign(q0) * u * texelSize * float2(1.0, -1.0);
    return half4(d, g.x, g.y, 1);
  }
        `)?.effect),
          (value = this.sdfRRectEffect?.makeShader([
            value4[0],
            value4[1],
            value4[2],
            value4[3],
            value4[4],
            value4[6],
            value4[8],
            value4[10],
            value2,
            value3,
          ])))
        : value5 &&
          ((this.sdfEllipseEffect ??= q.RuntimeEffect.Make(`
  uniform float4 rect;
  uniform float2 texelSize;

  half4 main(float2 p0) {
    float2 ab = (rect.zw - rect.xy) * 0.5;
    float2 pc = p0 * texelSize - (rect.xy + rect.zw) * 0.5;
    float2 p = abs(pc);
    float d;
    float2 n;
    if (ab.x == ab.y) {
      float len = length(p);
      d = ab.x - len;
      n = len > 0.0 ? -p / len : float2(0.0);
    } else {
      float2 q = ab * (p - ab);
      float2 cs = normalize(q.x < q.y ? float2(0.01, 1.0) : float2(1.0, 0.01));
      for (int i = 0; i < 5; i++) {
        float2 u = ab * cs;
        float2 v = ab * float2(-cs.y, cs.x);
        float a = dot(p - u, v);
        float c = dot(p - u, u) + dot(v, v);
        float b = sqrt(c * c - a * a);
        cs = float2(cs.x * b - cs.y * a, cs.y * b + cs.x * a) / c;
      }
      bool outside = dot(p / ab, p / ab) > 1.0;
      d = distance(p, ab * cs) * (outside ? -1.0 : 1.0);
      n = -normalize(cs / ab);
    }
    float2 g = sign(pc) * n * texelSize * float2(1.0, -1.0);
    return half4(d, g.x, g.y, 1);
  }
        `)?.effect),
          (value = this.sdfEllipseEffect?.makeShader([
            value5[0],
            value5[1],
            value5[2],
            value5[3],
            value2,
            value3,
          ])));
    }
    if (value) {
      let value2;
      try {
        if (
          ((value2 = q.MakeRenderTarget(
            arg1,
            {
              width: sdfWidth,
              height: sdfHeight,
              colorType: q.ColorType.RGBA_F16,
              colorSpace: q.ColorSpace.SRGBLinear,
              alphaType: q.AlphaType.Premul,
            },
            1,
          )),
          !value2)
        )
          return;
        let paint = new q.Paint();
        paint.setBlendMode(q.BlendMode.Src);
        paint.setShader(value);
        value2.getCanvas().drawPaint(paint);
        paint.delete();
        let result2 = value2.makeImageSnapshot(),
          result3 = result2.reinterpretColorSpace(q.ColorSpace.SRGB);
        result2.delete();
        return result3;
      } finally {
        value.delete();
        value2?.delete();
      }
    }
    let result = f3t(arg1, arg2, arg3, arg4, sdfWidth, sdfHeight, arg6);
    if (result)
      try {
        return this.generateSDFFromAlphaGPU(arg1, result, sdfWidth, sdfHeight, sdfScale);
      } finally {
        result.delete();
      }
  }
  generateSDFFromAlphaGPU(arg1, arg2, arg3, arg4, arg5) {
    if (
      (16 - (32 - Math.clz32(u3t)),
      (this.sdfInitEffect ??= q.RuntimeEffect.Make(`
  #version 300
  
  uniform shader alpha;
  
  inline half4 packFixed(float2 v) {
    int2 fp = int2(v * 32 + 0.5);
    return half4(float2((fp >> 8) & 0xFF) / 255.0, float2(fp & 0xFF) / 255.0).xzyw;
  }
  
  half4 main(float2 p) {
    float a = alpha.eval(p).a;
    float4 aa = float4(
      alpha.eval(p + float2(1.0, 0.0)).a,
      alpha.eval(p + float2(0.0, 1.0)).a,
      alpha.eval(p + float2(-1.0, 0.0)).a,
      alpha.eval(p + float2(0.0, -1.0)).a
    );
  
    float4 edgeDirections = float4(lessThan((a - 0.5) * (aa - 0.5), float4(0, 0, 0, 0)));
    float edgeCount = dot(edgeDirections, edgeDirections);
    if (edgeCount == 0) {
      return half4(1, 1, 1, 1);
    }
  
    float4 x = (0.5 - a) / (aa - a + (1.0 - edgeDirections)) * (edgeDirections / edgeCount);
    return packFixed(p + x.xy - x.zw);
  }
        `).effect),
      (this.sdfJumpEffect ??= q.RuntimeEffect.Make(`
  #version 300
  
  uniform int jump;
  uniform shader prev;
  
  inline float2 unpackFixed(half4 c) {
    return float2((int2(c.xz * 255.0 + 0.5) << 8) | int2(c.yw * 255.0 + 0.5)) / 32;
  }
  
  half4 main(float2 p) {
    half4 closestPoint = half4(1, 1, 1, 1);
    float closestDist = 1e20;
    for (int i = -jump; i <= jump; i += jump) {
      for (int j = -jump; j <= jump; j += jump) {
        half4 point = prev.eval(p + float2(i, j));
        float2 dir = unpackFixed(point) - p;
        float dist = dot(dir, dir);
        if (dist < closestDist) {
          closestDist = dist;
          closestPoint = point;
        }
      }
    }
    return closestPoint;
  }
      `)?.effect),
      (this.sdfDistanceEffect ??= q.RuntimeEffect.Make(`
  #version 300
  
  uniform shader coords;
  uniform shader alpha;
  uniform float scale;
  
  inline float2 unpackFixed(half4 c) {
    return float2((int2(c.xz * 255.0 + 0.5) << 8) | int2(c.yw * 255.0 + 0.5)) / 32;
  }
  
  half4 main(float2 p) {
    float2 c = unpackFixed(coords.eval(p));
    return half4((alpha.eval(p).a >= 0.5 ? scale : -scale) * distance(c, p), 0, 0, 1);
  }
      `)?.effect),
      (this.sdfGradientEffect ??= q.RuntimeEffect.Make(`
  uniform shader dist;
  
  half4 main(float2 p) {
    float tl = dist.eval(p + float2(-1.0, -1.0)).r;
    float tc = dist.eval(p + float2( 0.0, -1.0)).r;
    float tr = dist.eval(p + float2( 1.0, -1.0)).r;
    float ml = dist.eval(p + float2(-1.0,  0.0)).r;
    float mc = dist.eval(p).r;
    float mr = dist.eval(p + float2( 1.0,  0.0)).r;
    float bl = dist.eval(p + float2(-1.0,  1.0)).r;
    float bc = dist.eval(p + float2( 0.0,  1.0)).r;
    float br = dist.eval(p + float2( 1.0,  1.0)).r;
  
    // Scharr operator
    float gx = (10.0 / 32.0) * (mr - ml) + (3.0 / 32.0) * (tr - tl + br - bl);
    float gy = (10.0 / 32.0) * (tc - bc) + (3.0 / 32.0) * (tl - bl + tr - br);
  
    return half4(mc, gx, gy, 1.0);
  }
      `)?.effect),
      !this.sdfInitEffect || !this.sdfJumpEffect || !this.sdfDistanceEffect || !this.sdfGradientEffect)
    )
      return;
    let handleAction = () =>
        arg2.makeShaderOptions(
          q.TileMode.Decal,
          q.TileMode.Decal,
          q.FilterMode.Linear,
          q.MipmapMode.Linear,
          [arg3 / arg2.width(), 0, 0, 0, 0, arg4 / arg2.height(), 0, 0, 0, 0, 1, 0, 0, 0, 0, 1],
        ),
      value,
      value2,
      value3;
    try {
      if (
        ((value = q.MakeRenderTarget(
          arg1,
          {
            width: arg3,
            height: arg4,
            colorType: q.ColorType.RGBA_8888,
            colorSpace: q.ColorSpace.SRGBLinear,
            alphaType: q.AlphaType.Premul,
          },
          1,
        )),
        !value ||
          ((value2 = q.MakeRenderTarget(
            arg1,
            {
              width: arg3,
              height: arg4,
              colorType: q.ColorType.R16_float,
              colorSpace: q.ColorSpace.SRGBLinear,
              alphaType: q.AlphaType.Premul,
            },
            1,
          )),
          !value2))
      )
        return;
      {
        let result3 = handleAction(),
          result4 = this.sdfInitEffect.makeShaderWithChildren(void 0, [result3]);
        result3.delete();
        let paint = new q.Paint();
        paint.setBlendMode(q.BlendMode.Src);
        paint.setShader(result4);
        result4.delete();
        value.getCanvas().drawPaint(paint);
        paint.delete();
      }
      let value4 = new ArrayBuffer(this.sdfJumpEffect.getUniformSize()),
        value5 = new Uint32Array(value4),
        value6 = new Uint8Array(value4);
      for (
        let value7 = 1 << (31 - Math.clz32(Math.max(value.width(), value.height())));
        value7 !== 0;
        value7 >>= 1
      ) {
        let paint = new q.Paint();
        paint.setBlendMode(q.BlendMode.Src);
        let result3 = value.makeImageSnapshot(),
          result4 = result3.makeShaderOptions(
            q.TileMode.Clamp,
            q.TileMode.Clamp,
            q.FilterMode.Nearest,
            q.MipmapMode.None,
          );
        result3.delete();
        value5[0] = value7;
        let result5 = this.sdfJumpEffect.makeShaderWithChildren(value6, [result4]);
        result4.delete();
        paint.setShader(result5);
        result5.delete();
        value.getCanvas().drawPaint(paint);
        paint.delete();
      }
      {
        let paint = new q.Paint();
        paint.setBlendMode(q.BlendMode.Src);
        let result3 = value.makeImageSnapshot(),
          result4 = result3.makeShaderOptions(
            q.TileMode.Clamp,
            q.TileMode.Clamp,
            q.FilterMode.Nearest,
            q.MipmapMode.None,
          );
        result3.delete();
        let result5 = handleAction(),
          result6 = this.sdfDistanceEffect.makeShaderWithChildren([1 / arg5], [result4, result5]);
        result4.delete();
        result5.delete();
        paint.setShader(result6);
        let result7 = q.ImageFilter.MakeBlur(g6(6), g6(6), q.TileMode.Clamp, void 0);
        paint.setImageFilter(result7);
        result6.delete();
        result7.delete();
        value2.getCanvas().drawPaint(paint);
        paint.delete();
      }
      if (
        ((value3 = q.MakeRenderTarget(
          arg1,
          {
            width: arg3,
            height: arg4,
            colorType: q.ColorType.RGBA_F16,
            colorSpace: q.ColorSpace.SRGBLinear,
            alphaType: q.AlphaType.Premul,
          },
          1,
        )),
        !value3)
      )
        return;
      {
        let paint = new q.Paint();
        paint.setBlendMode(q.BlendMode.Src);
        let result3 = value2.makeImageSnapshot(),
          result4 = result3.makeShaderOptions(
            q.TileMode.Clamp,
            q.TileMode.Clamp,
            q.FilterMode.Nearest,
            q.MipmapMode.None,
          );
        result3.delete();
        let result5 = this.sdfGradientEffect.makeShaderWithChildren(void 0, [result4]);
        result4.delete();
        paint.setShader(result5);
        result5.delete();
        value3.getCanvas().drawPaint(paint);
        paint.delete();
      }
      let result = value3.makeImageSnapshot(),
        result2 = result.reinterpretColorSpace(q.ColorSpace.SRGB);
      result.delete();
      return result2;
    } finally {
      value?.delete();
      value2?.delete();
      value3?.delete();
    }
  }
  generateSDFSoftware(arg1, arg2, arg3, arg4, arg5) {
    let { sdfWidth, sdfHeight, sdfScale } = h3t(arg2, arg3, arg4),
      value = new Float16Array(sdfWidth * sdfHeight * 4),
      value2 = true;
    if (!arg5) {
      let value3 = arg2 / sdfWidth,
        value4 = arg3 / sdfHeight,
        result = arg1.isRect(),
        value5 = result
          ? [result[0], result[1], result[2], result[3], 0, 0, 0, 0, 0, 0, 0, 0]
          : arg1.isRRect(),
        value6 = value5 ? void 0 : arg1.isOval();
      if (
        value5 &&
        f3(value5[4], value5[5], xw) &&
        f3(value5[6], value5[7], xw) &&
        f3(value5[8], value5[9], xw) &&
        f3(value5[10], value5[11], xw)
      ) {
        let [value7, value8, value9, value10, value11, , value12, , value13, , value14] = value5,
          value15 = (value9 - value7) / 2,
          value16 = (value10 - value8) / 2,
          value17 = (value7 + value9) / 2,
          value18 = (value8 + value10) / 2,
          value19 = 0.5 * value4 - value18;
        for (let number = 0, number2 = 0; number < sdfHeight; number++, value19 += value4) {
          let value20 = 0.5 * value3 - value17;
          for (let number3 = 0; number3 < sdfWidth; number3++, number2 += 4, value20 += value3) {
            let value21 =
                value20 < 0 ? (value19 < 0 ? value11 : value14) : value19 < 0 ? value12 : value13,
              value22 = Math.abs(value20) - value15 + value21,
              value23 = Math.abs(value19) - value16 + value21,
              value24,
              value25,
              value26;
            if (value22 > 0 && value23 > 0) {
              let result2 = Math.sqrt(value22 * value22 + value23 * value23),
                value27 = 1 / result2;
              value24 = value21 - result2;
              value25 = value22 * value27;
              value26 = value23 * value27;
            } else
              ((value24 = value21 - Math.max(value22, value23)),
                (value25 = +(value22 > value23)),
                (value26 = value22 > value23 ? 0 : 1));
            value[number2] = value24;
            value[number2 + 1] = -Math.sign(value20) * value25 * value3;
            value[number2 + 2] = Math.sign(value19) * value26 * value4;
            value[number2 + 3] = 1;
          }
        }
        value2 = false;
      } else if (value6) {
        let [value7, value8, value9, value10] = value6,
          value11 = (value9 - value7) / 2,
          value12 = (value10 - value8) / 2,
          value13 = (value7 + value9) / 2,
          value14 = (value8 + value10) / 2;
        if (value11 === value12) {
          let value15 = 0.5 * value4 - value14;
          for (let number = 0, number2 = 0; number < sdfHeight; number++, value15 += value4) {
            let result2 = Math.abs(value15),
              value16 = 0.5 * value3 - value13;
            for (let number3 = 0; number3 < sdfWidth; number3++, number2 += 4, value16 += value3) {
              let result3 = Math.abs(value16),
                result4 = Math.sqrt(result3 * result3 + result2 * result2),
                value17 = result4 > 0 ? -1 / result4 : 0;
              value[number2] = value11 - result4;
              value[number2 + 1] = Math.sign(value16) * result3 * value17 * value3;
              value[number2 + 2] = -Math.sign(value15) * result2 * value17 * value4;
              value[number2 + 3] = 1;
            }
          }
        } else {
          let value15 = 1 / value11,
            value16 = 1 / value12,
            value17 = value15 * value15,
            value18 = value16 * value16,
            result2 = Math.sqrt(1.0001),
            value19 = 0.01 / result2,
            value20 = 1 / result2,
            value21 = 0.5 * value4 - value14;
          for (let number = 0, number2 = 0; number < sdfHeight; number++, value21 += value4) {
            let result3 = Math.abs(value21),
              value22 = 0.5 * value3 - value13;
            for (let number3 = 0; number3 < sdfWidth; number3++, number2 += 4, value22 += value3) {
              let result4 = Math.abs(value22),
                value23 = value11 * (result4 - value11),
                value24 = value12 * (result3 - value12),
                value25 = value23 < value24 ? value19 : value20,
                value26 = value23 < value24 ? value20 : value19;
              for (let number4 = 0; number4 < 5; number4++) {
                let value33 = value11 * value25,
                  value34 = value12 * value26,
                  value35 = -value11 * value26,
                  value36 = value12 * value25,
                  value37 = (result4 - value33) * value35 + (result3 - value34) * value36,
                  value38 =
                    (result4 - value33) * value33 +
                    (result3 - value34) * value34 +
                    value35 * value35 +
                    value36 * value36,
                  result5 = Math.sqrt(value38 * value38 - value37 * value37),
                  value39 = 1 / value38,
                  value40 = (value25 * result5 - value26 * value37) * value39;
                value26 = (value26 * result5 + value25 * value37) * value39;
                value25 = value40;
              }
              let value27 = result4 * result4 * value17 + result3 * result3 * value18 > 1,
                value28 = result4 - value11 * value25,
                value29 = result3 - value12 * value26,
                value30 = value25 * value15,
                value31 = value26 * value16,
                value32 = -1 / Math.sqrt(value30 * value30 + value31 * value31);
              value30 *= value32;
              value31 *= value32;
              value[number2] = Math.sqrt(value28 * value28 + value29 * value29) * (value27 ? -1 : 1);
              value[number2 + 1] = Math.sign(value22) * value30 * value3;
              value[number2 + 2] = -Math.sign(value21) * value31 * value4;
              value[number2 + 3] = 1;
            }
          }
        }
        value2 = false;
      }
    }
    if (value2) {
      let result = f3t(void 0, arg1, arg2, arg3, sdfWidth, sdfHeight, arg5);
      if (!result) return;
      let result2 = this.generateSDFFromAlphaSoftware(result, sdfWidth, sdfHeight, sdfScale);
      if ((result.delete(), !result2)) return;
      value = result2;
    }
    return m3t(value, sdfWidth, sdfHeight);
  }
  generateSDFFromAlphaSoftware(arg1, arg2, arg3, arg4) {
    let value = new Float16Array(arg2 * arg3 * 4),
      result = p3t(arg1, arg2, arg3);
    if (!result) return;
    let handleAction = (arg12, arg22) =>
        arg12 >= 0 && arg22 >= 0 && arg12 < arg2 && arg22 < arg3
          ? result[arg22 * arg2 + arg12] / 255
          : 0,
      result2 = new Float32Array(arg2 * arg3 * 2).fill(2 * Math.max(arg2, arg3));
    for (let number = 0; number < arg3; number++)
      for (let number2 = 0; number2 < arg2; number2++) {
        let result3 = handleAction(number2, number),
          result4 = handleAction(number2 + 1, number),
          result5 = handleAction(number2, number + 1),
          result6 = handleAction(number2 - 1, number),
          result7 = handleAction(number2, number - 1),
          value4 = (result3 - 0.5) * (result4 - 0.5) < 0,
          value5 = (result3 - 0.5) * (result5 - 0.5) < 0,
          value6 = (result3 - 0.5) * (result6 - 0.5) < 0,
          value7 = (result3 - 0.5) * (result7 - 0.5) < 0,
          value8 = +!!value4 + +!!value5 + +!!value6 + +!!value7;
        if (value8 === 0) continue;
        let value9 = value4 ? (0.5 - result3) / (result4 - result3) : 0,
          value10 = value5 ? (0.5 - result3) / (result5 - result3) : 0,
          value11 = value6 ? (0.5 - result3) / (result6 - result3) : 0,
          value12 = value7 ? (0.5 - result3) / (result7 - result3) : 0,
          value13 = number * arg2 + number2;
        result2[value13 * 2] = number2 + (value9 - value11) / value8;
        result2[value13 * 2 + 1] = number + (value10 - value12) / value8;
      }
    for (let value4 = 1 << (31 - Math.clz32(Math.max(arg2, arg3))); value4 !== 0; value4 >>= 1)
      for (let number = 0, number2 = 0; number < arg3; number++)
        for (let number3 = 0; number3 < arg2; number3++, number2 += 2) {
          let value5 = number3 - result2[number2],
            value6 = number - result2[number2 + 1],
            value7 = value5 * value5 + value6 * value6,
            value8 = number + value4 < arg3 ? value4 : 0,
            value9 = number3 + value4 < arg2 ? value4 : 0;
          for (let value10 = number >= value4 ? -value4 : 0; value10 <= value8; value10 += value4) {
            let value11 = number + value10;
            for (let value12 = number3 >= value4 ? -value4 : 0; value12 <= value9; value12 += value4) {
              let value13 = (value11 * arg2 + number3 + value12) * 2,
                value14 = result2[value13],
                value15 = result2[value13 + 1],
                value16 = number3 - value14,
                value17 = number - value15,
                value18 = value16 * value16 + value17 * value17;
              value18 < value7 &&
                ((value7 = value18), (result2[number2] = value14), (result2[number2 + 1] = value15));
            }
          }
        }
    let value2 = new Float32Array(arg2 * arg3),
      value3 = 1 / arg4;
    for (let number = 0, number2 = 0; number < arg3; number++)
      for (let number3 = 0; number3 < arg2; number3++, number2++) {
        let value4 = number * arg2 + number3,
          value5 = number3 - result2[number2 * 2],
          value6 = number - result2[number2 * 2 + 1];
        value2[value4] =
          (result[number2] >= 128 ? 1 : -1) * Math.sqrt(value5 * value5 + value6 * value6) * value3;
      }
    g3t(value2, arg2, arg3, g6(6));
    for (let number = 0, number2 = 0; number < arg3; number++) {
      let value4 = number === arg3 - 1 ? 0 : arg2,
        value5 = number === 0 ? 0 : -arg2;
      for (let number3 = 0; number3 < arg2; number3++, number2++) {
        let value6 = number3 === arg2 - 1 ? 0 : 1,
          value7 = number3 === 0 ? 0 : -1,
          value8 = value2[number2 + value7 + value5],
          value9 = value2[number2 + value5],
          value10 = value2[number2 + value6 + value5],
          value11 = value2[number2 + value7],
          value12 = value2[number2],
          value13 = value2[number2 + value6],
          value14 = value2[number2 + value7 + value4],
          value15 = value2[number2 + value4],
          value16 = value2[number2 + value6 + value4],
          value17 = 0.3125 * (value13 - value11) + (3 / 32) * (value10 - value8 + value16 - value14),
          value18 = 0.3125 * (value9 - value15) + (3 / 32) * (value8 - value14 + value10 - value16),
          value19 = number2 * 4;
        value[value19] = value12;
        value[value19 + 1] = value17;
        value[value19 + 2] = value18;
        value[value19 + 3] = 1;
      }
    }
    return value;
  }
};
function f3t(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  let options = {
      width: arg5,
      height: arg6,
      colorType: q.ColorType.Alpha_8,
      colorSpace: q.ColorSpace.SRGBLinear,
      alphaType: q.AlphaType.Premul,
    },
    value = arg1 ? q.MakeRenderTarget(arg1, options, 1) : q.Surface.MakeSurfaceWithInfo(options);
  if (!value) return;
  let canvas = value.getCanvas();
  canvas.clear(0, 0, 0, 0);
  let paint = new q.Paint();
  paint.setColorComponents(1, 1, 1, 1);
  paint.setAntiAlias(true);
  canvas.save();
  canvas.scale(arg5 / arg3, arg6 / arg4);
  arg7 && canvas.clipPath(arg7.path, arg7.op, true);
  canvas.drawPath(arg2, paint);
  canvas.restore();
  paint.delete();
  let result = value.makeImageSnapshot();
  value.delete();
  return result;
}

function p3t(arg1, arg2, arg3) {
  let result = q.Surface.MakeSurfaceWithInfo({
    width: arg2,
    height: arg3,
    colorType: q.ColorType.Alpha_8,
  });
  if (!result) return;
  let canvas = result.getCanvas();
  canvas.clear(0, 0, 0, 0);
  canvas.drawImageRect(
    arg1,
    [0, 0, arg1.width(), arg1.height()],
    [0, 0, arg2, arg3],
    void 0,
    false,
    q.FilterMode.Linear,
    q.MipmapMode.Linear,
  );
  let result2 = result.makeImageSnapshot(),
    result3 = result2.readPixels(0, 0, {
      width: arg2,
      height: arg3,
      colorType: q.ColorType.Alpha_8,
      alphaType: q.AlphaType.Premul,
    });
  result2.delete();
  result.delete();
  return result3;
}

function m3t(arg1, arg2, arg3) {
  let value;
  try {
    value = q.Surface.MakeSurfaceWithInfo({
      width: arg2,
      height: arg3,
      colorType: q.ColorType.RGBA_F16,
      colorSpace: q.ColorSpace.SRGB,
      alphaType: q.AlphaType.Premul,
    });
    return value
      ?.getCanvas()
      .writePixels(
        new Uint8Array(arg1.buffer),
        arg2,
        arg3,
        0,
        0,
        q.AlphaType.Premul,
        q.ColorType.RGBA_F16,
        q.ColorSpace.SRGB,
      )
      ? value.makeImageSnapshot()
      : void 0;
  } finally {
    value?.delete();
  }
}

function h3t(arg1, arg2, arg3) {
  let value = Math.max(arg1, arg2) * arg3,
    value2 = (arg3 * Math.min(value, u3t)) / value;
  return {
    sdfWidth: Math.ceil(arg1 * value2),
    sdfHeight: Math.ceil(arg2 * value2),
    sdfScale: value2,
  };
}

function g3t(arg1, arg2, arg3, arg4) {
  if (arg4 <= 0) return;
  let result = Math.max(1, Math.ceil(arg4 * 3)),
    value = new Float32Array(result + 1);
  value[0] = 1;
  let value2 = value[0];
  for (let number = 1; number <= result; number++)
    ((value[number] = Math.exp(-(number * number) / (2 * arg4 * arg4))), (value2 += 2 * value[number]));
  let value3 = 1 / value2;
  for (let number = 0; number <= result; number++) value[number] *= value3;
  let value4 = new Float32Array(Math.max(arg2, arg3));
  {
    let result2 = Math.min(result, arg2),
      result3 = Math.max(result2, arg2 - result);
    for (let number = 0, number2 = 0; number < arg3; number++) {
      let value5 = number2,
        number3 = 0;
      for (; number3 < result2; number3++, number2++) {
        let value6 = arg1[number2] * value[0];
        for (let number4 = 1; number4 <= result; number4++) {
          let result4 = Math.max(0, number3 - number4),
            result5 = Math.min(arg2 - 1, number3 + number4);
          value6 += (arg1[value5 + result4] + arg1[value5 + result5]) * value[number4];
        }
        value4[number3] = value6;
      }
      for (; number3 < result3; number3++, number2++) {
        let value6 = arg1[number2] * value[0];
        for (let number4 = 1; number4 <= result; number4++)
          value6 += (arg1[number2 - number4] + arg1[number2 + number4]) * value[number4];
        value4[number3] = value6;
      }
      for (; number3 < arg2; number3++, number2++) {
        let value6 = arg1[number2] * value[0];
        for (let number4 = 1; number4 <= result; number4++) {
          let result4 = Math.max(0, number3 - number4),
            result5 = Math.min(arg2 - 1, number3 + number4);
          value6 += (arg1[value5 + result4] + arg1[value5 + result5]) * value[number4];
        }
        value4[number3] = value6;
      }
      arg1.set(value4.subarray(0, arg2), value5);
    }
  }
  {
    let result2 = Math.min(result, arg3),
      result3 = Math.max(result2, arg3 - result);
    for (let number = 0; number < arg2; number++) {
      let value5 = number,
        number2 = 0;
      for (; number2 < result2; number2++, value5 += arg2) {
        let value6 = arg1[value5] * value[0];
        for (let number3 = 1; number3 <= result; number3++) {
          let value7 = Math.max(0, number2 - number3) * arg2 + number,
            value8 = Math.min(arg3 - 1, number2 + number3) * arg2 + number;
          value6 += (arg1[value7] + arg1[value8]) * value[number3];
        }
        value4[number2] = value6;
      }
      for (; number2 < result3; number2++, value5 += arg2) {
        let value6 = arg1[value5] * value[0];
        for (let number3 = 1, value7 = arg2; number3 <= result; number3++, value7 += arg2)
          value6 += (arg1[value5 - value7] + arg1[value5 + value7]) * value[number3];
        value4[number2] = value6;
      }
      for (; number2 < arg3; number2++, value5 += arg2) {
        let value6 = arg1[value5] * value[0];
        for (let number3 = 1; number3 <= result; number3++) {
          let value7 = Math.max(0, number2 - number3) * arg2 + number,
            value8 = Math.min(arg3 - 1, number2 + number3) * arg2 + number;
          value6 += (arg1[value7] + arg1[value8]) * value[number3];
        }
        value4[number2] = value6;
      }
      for (let number3 = 0, value6 = number; number3 < arg3; number3++, value6 += arg2)
        arg1[value6] = value4[number3];
    }
  }
}

export { O4t, Z4t, _4t, a3t, d3t, e4t, g4t, l3t, mw, o3t, r3t };
