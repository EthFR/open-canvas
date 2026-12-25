import { Dwt, EC, Ekt, Jn, SceneGraph, Ti, Tkt, Xb, _a, _n, cmt, designStyles, pn, rb } from "../runtime.js";

var colorThemes = {
  "Alpine Terracotta": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F9F9F9`,
    "surface.tertiary": `#F3F4F6`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#666666`,
    "foreground.muted": `#999999`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#EEEEEE`,
    "accent.primary": `#5D5DFF`,
    "accent.secondary": `#E07A5F`,
    "accent.tertiary": `#3D5A80`,
    "status.success": `#4CAF50`,
    "status.warning": `#FF9800`,
    "status.error": `#E53935`,
    "status.info": `#5D5DFF`
  },
  "Amber Night": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F5F5F5`,
    "surface.tertiary": `#EEEEEE`,
    "surface.inverse": `#000000`,
    "foreground.primary": `#000000`,
    "foreground.secondary": `#4B5563`,
    "foreground.muted": `#9CA3AF`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#000000`,
    "border.subtle": `#E5E7EB`,
    "accent.primary": `#FF9800`,
    "accent.secondary": `#708DA9`,
    "accent.tertiary": `#D4A574`,
    "status.success": `#4CAF50`,
    "status.warning": `#FF9800`,
    "status.error": `#F44336`,
    "status.info": `#2196F3`
  },
  "Bold Tangerine": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F5F5F5`,
    "surface.tertiary": `#EEEEEE`,
    "surface.inverse": `#000000`,
    "foreground.primary": `#000000`,
    "foreground.secondary": `#444444`,
    "foreground.muted": `#888888`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#000000`,
    "border.subtle": `#CCCCCC`,
    "accent.primary": `#FF6B35`,
    "accent.secondary": `#FFEB3B`,
    "accent.tertiary": `#9C27B0`,
    "status.success": `#4CAF50`,
    "status.warning": `#FF9800`,
    "status.error": `#F44336`,
    "status.info": `#2196F3`
  },
  "Carbon Frost": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F7F8FA`,
    "surface.tertiary": `#EEF0F2`,
    "surface.inverse": `#0A0A0A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#666666`,
    "foreground.muted": `#888888`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#EEF0F2`,
    "accent.primary": `#4A9FD8`,
    "accent.secondary": `#0A0A0A`,
    "accent.tertiary": `#B3D9F0`,
    "status.success": `#5DA876`,
    "status.warning": `#D4956A`,
    "status.error": `#C96B6B`,
    "status.info": `#4A9FD8`
  },
  "Deep Space Neon": {
    "surface.primary": `#0A0A0AFF`,
    "surface.secondary": `#1A1A1AFF`,
    "surface.tertiary": `#27272AFF`,
    "surface.inverse": `#FFFFFFFF`,
    "foreground.primary": `#FFFFFFFF`,
    "foreground.secondary": `#A1A1AAFF`,
    "foreground.muted": `#71717AFF`,
    "foreground.inverse": `#0A0A0AFF`,
    "border.primary": `#27272AFF`,
    "border.subtle": `#1A1A1AFF`,
    "accent.primary": `#A855F7FF`,
    "accent.secondary": `#EC4899FF`,
    "accent.tertiary": `#06B6D4FF`,
    "status.success": `#22C55EFF`,
    "status.warning": `#EAB308FF`,
    "status.error": `#EF4444FF`,
    "status.info": `#3B82F6FF`
  },
  "Electric Cobalt": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F7F8FA`,
    "surface.tertiary": `#EEF0F4`,
    "surface.inverse": `#0062FF`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#4B5563`,
    "foreground.muted": `#9CA3AF`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#D1D5DB`,
    "border.subtle": `#E5E7EB`,
    "accent.primary": `#0062FF`,
    "accent.secondary": `#4F46E5`,
    "accent.tertiary": `#10B981`,
    "status.success": `#10B981`,
    "status.warning": `#F59E0B`,
    "status.error": `#EF4444`,
    "status.info": `#0062FF`
  },
  "Fern Journal": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F4F5F5`,
    "surface.tertiary": `#F0F4F1`,
    "surface.inverse": `#1E3322`,
    "foreground.primary": `#1E3322`,
    "foreground.secondary": `#6B7B6B`,
    "foreground.muted": `#808A80`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1E3322`,
    "border.subtle": `#F4F5F5`,
    "accent.primary": `#2D6B3F`,
    "accent.secondary": `#E85D45`,
    "accent.tertiary": `#D4A020`,
    "status.success": `#2D6B3F`,
    "status.warning": `#D4A020`,
    "status.error": `#E85D45`,
    "status.info": `#4A7A8A`
  },
  "Forest Sage": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#C8DBBCFF`,
    "surface.tertiary": `#D6E4E8FF`,
    "surface.inverse": `#1B3A28FF`,
    "foreground.primary": `#1B3A28FF`,
    "foreground.secondary": `#4A6B52FF`,
    "foreground.muted": `#7A9A80FF`,
    "foreground.inverse": `#FFFFFFFF`,
    "border.primary": `#1B3A28FF`,
    "border.subtle": `#D6DDD0FF`,
    "accent.primary": `#2D5E3AFF`,
    "accent.secondary": `#4A8C5EFF`,
    "accent.tertiary": `#A8CCAFFF`,
    "status.success": `#2D6B3FFF`,
    "status.warning": `#C4943AFF`,
    "status.error": `#C96B6BFF`,
    "status.info": `#4A7A8AFF`
  },
  "Heritage Warmth": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F5F6F7`,
    "surface.tertiary": `#E6E8EB`,
    "surface.inverse": `#2D2926FF`,
    "foreground.primary": `#2D2926FF`,
    "foreground.secondary": `#5E5954FF`,
    "foreground.muted": `#8C8782FF`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#2D2926FF`,
    "border.subtle": `#D6DADE`,
    "accent.primary": `#7D6B3DFF`,
    "accent.secondary": `#4A3F24FF`,
    "accent.tertiary": `#B5A682FF`,
    "status.success": `#4A6741FF`,
    "status.warning": `#A67C37FF`,
    "status.error": `#8B3A3AFF`,
    "status.info": `#4A5D76FF`
  },
  "Lavender Cream": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F5F3FA`,
    "surface.tertiary": `#EAE6F2`,
    "surface.inverse": `#FFD700`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#666666`,
    "foreground.muted": `#999999`,
    "foreground.inverse": `#1A1A1A`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#EEEEEE`,
    "accent.primary": `#A881C2`,
    "accent.secondary": `#FF4500`,
    "accent.tertiary": `#0000FF`,
    "status.success": `#10B981`,
    "status.warning": `#F59E0B`,
    "status.error": `#EF4444`,
    "status.info": `#6366F1`
  },
  "Lavender Mist": {
    "surface.primary": `#F5F5F5`,
    "surface.secondary": `#EBEBEB`,
    "surface.tertiary": `#E0E0E0`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#666666`,
    "foreground.muted": `#D1D1D1`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#CCCCCC`,
    "border.subtle": `#E0E0E0`,
    "accent.primary": `#8B5CF6`,
    "accent.secondary": `#10B981`,
    "accent.tertiary": `#EF4444`,
    "status.success": `#10B981`,
    "status.warning": `#F59E0B`,
    "status.error": `#EF4444`,
    "status.info": `#8B5CF6`
  },
  "Minimal Ink": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F7F7F7`,
    "surface.tertiary": `#F0F0F0`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#666666`,
    "foreground.muted": `#999999`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#E5E5E5`,
    "accent.primary": `#0066FF`,
    "accent.secondary": `#CCFF00`,
    "accent.tertiary": `#D946EF`,
    "status.success": `#22C55E`,
    "status.warning": `#F59E0B`,
    "status.error": `#EF4444`,
    "status.info": `#0066FF`
  },
  "Onyx Peach": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F7F8FA`,
    "surface.tertiary": `#EBF5FF`,
    "surface.inverse": `#0F0F0F`,
    "foreground.primary": `#000000`,
    "foreground.secondary": `#333333`,
    "foreground.muted": `#888888`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#333333`,
    "border.subtle": `#E5E7EB`,
    "accent.primary": `#007AFF`,
    "accent.secondary": `#FF9500`,
    "accent.tertiary": `#5856D6`,
    "status.success": `#34C759`,
    "status.warning": `#FF9500`,
    "status.error": `#FF3B30`,
    "status.info": `#007AFF`
  },
  "Parchment Gold": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#1E1E1E`,
    "surface.tertiary": `#384F84`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#4A4A4A`,
    "foreground.muted": `#777777`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#E5E0D8`,
    "border.subtle": `#EEECE8`,
    "accent.primary": `#C8B496`,
    "accent.secondary": `#384F84`,
    "accent.tertiary": `#D4C4AA`,
    "status.success": `#5C7A64`,
    "status.warning": `#C8A060`,
    "status.error": `#8B4040`,
    "status.info": `#5B72A0`
  },
  "Prismatic White": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F7F8FA`,
    "surface.tertiary": `#EEF0F4`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#4B5563`,
    "foreground.muted": `#9CA3AF`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#D1D5DB`,
    "border.subtle": `#E5E7EB`,
    "accent.primary": `#635BFF`,
    "accent.secondary": `#FF9D00`,
    "accent.tertiary": `#FF006E`,
    "status.success": `#10B981`,
    "status.warning": `#F59E0B`,
    "status.error": `#EF4444`,
    "status.info": `#635BFF`
  },
  "Rose Charcoal": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F3F4F6`,
    "surface.tertiary": `#FFC1E3`,
    "surface.inverse": `#000000`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#4B5563`,
    "foreground.muted": `#9CA3AF`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#E5E7EB`,
    "accent.primary": `#FF4FB6`,
    "accent.secondary": `#7C3AED`,
    "accent.tertiary": `#3B82F6`,
    "status.success": `#10B981`,
    "status.warning": `#F59E0B`,
    "status.error": `#EF4444`,
    "status.info": `#3B82F6`
  },
  "Solar Warmth": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F9F9F9`,
    "surface.tertiary": `#F3F3F3`,
    "surface.inverse": `#111827`,
    "foreground.primary": `#111827`,
    "foreground.secondary": `#4B5563`,
    "foreground.muted": `#9CA3AF`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#D1D5DB`,
    "border.subtle": `#E5E7EB`,
    "accent.primary": `#FACC15`,
    "accent.secondary": `#F59E0B`,
    "accent.tertiary": `#FDE68A`,
    "status.success": `#10B981`,
    "status.warning": `#F59E0B`,
    "status.error": `#EF4444`,
    "status.info": `#3B82F6`
  },
  "Spring Meadow": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F0F5F2`,
    "surface.tertiary": `#E2ECE6`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#4B5563`,
    "foreground.muted": `#9CA3AF`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#E0DCD4`,
    "accent.primary": `#72D350`,
    "accent.secondary": `#FFF000`,
    "accent.tertiary": `#7C3AED`,
    "status.success": `#72D350`,
    "status.warning": `#FFF000`,
    "status.error": `#EF4444`,
    "status.info": `#3B82F6`
  },
  "Tangerine Orbit": {
    "surface.primary": `#FFFFFFFF`,
    "surface.secondary": `#F7F8FAFF`,
    "surface.tertiary": `#EEF0F2FF`,
    "surface.inverse": `#0A0A0AFF`,
    "foreground.primary": `#1A1A1AFF`,
    "foreground.secondary": `#666666FF`,
    "foreground.muted": `#888888FF`,
    "foreground.inverse": `#FFFFFFFF`,
    "border.primary": `#E5E7EBFF`,
    "border.subtle": `#F3F4F6FF`,
    "accent.primary": `#FF5C00FF`,
    "accent.secondary": `#FF8533FF`,
    "accent.tertiary": `#FFB380FF`,
    "status.success": `#4CAF50FF`,
    "status.warning": `#F5A623FF`,
    "status.error": `#E53935FF`,
    "status.info": `#2196F3FF`
  },
  "Terminal Green": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F5F5F5`,
    "surface.tertiary": `#EBEBEB`,
    "surface.inverse": `#000000`,
    "foreground.primary": `#000000`,
    "foreground.secondary": `#333333`,
    "foreground.muted": `#666666`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#000000`,
    "border.subtle": `#CCCCCC`,
    "accent.primary": `#00FF00`,
    "accent.secondary": `#000000`,
    "accent.tertiary": `#80FF80`,
    "status.success": `#00CC00`,
    "status.warning": `#CCCC00`,
    "status.error": `#CC2200`,
    "status.info": `#0088CC`
  },
  "Twilight Garden": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#F8F8F8`,
    "surface.tertiary": `#F0F0F0`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#999999`,
    "foreground.muted": `#CCCCCC`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#CCCCCC`,
    "border.subtle": `#E5E5E5`,
    "accent.primary": `#4B0082`,
    "accent.secondary": `#90EE90`,
    "accent.tertiary": `#FFB6C1`,
    "status.success": `#4CAF50`,
    "status.warning": `#FF9800`,
    "status.error": `#EF4444`,
    "status.info": `#4B0082`
  },
  "Violet Bloom": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#FDE2D9`,
    "surface.tertiary": `#E0F7FA`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#4B5563`,
    "foreground.muted": `#9CA3AF`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#E5E7EB`,
    "accent.primary": `#7B61FF`,
    "accent.secondary": `#003322`,
    "accent.tertiary": `#A3E635`,
    "status.success": `#10B981`,
    "status.warning": `#F59E0B`,
    "status.error": `#EF4444`,
    "status.info": `#7B61FF`
  },
  "Violet Void": {
    "surface.primary": `#1A1A2E`,
    "surface.secondary": `#141425`,
    "surface.tertiary": `#2D1B4D`,
    "surface.inverse": `#0A0A0A`,
    "foreground.primary": `#FFFFFF`,
    "foreground.secondary": `#C0C0C0`,
    "foreground.muted": `#A1A1A1`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#333344`,
    "border.subtle": `#222233`,
    "accent.primary": `#582CFF`,
    "accent.secondary": `#BF40FF`,
    "accent.tertiary": `#00F2FF`,
    "status.success": `#34D399`,
    "status.warning": `#FBBF24`,
    "status.error": `#F87171`,
    "status.info": `#60A5FA`
  },
  "Warm Concrete": {
    "surface.primary": `#E8E9EB`,
    "surface.secondary": `#D7DADF`,
    "surface.tertiary": `#BDC3CA`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#666666`,
    "foreground.muted": `#999999`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#E0E0E0`,
    "accent.primary": `#8F5A3C`,
    "accent.secondary": `#C2956A`,
    "accent.tertiary": `#A38979`,
    "status.success": `#6B7A5E`,
    "status.warning": `#B5823A`,
    "status.error": `#8B4040`,
    "status.info": `#5A7A8F`
  },
  "Warm Linen": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#E8ECEF`,
    "surface.tertiary": `#C3DED8`,
    "surface.inverse": `#1A1A1A`,
    "foreground.primary": `#1A1A1A`,
    "foreground.secondary": `#3D3D3D`,
    "foreground.muted": `#6B6B6B`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#1A1A1A`,
    "border.subtle": `#CAD0D6`,
    "accent.primary": `#D4916E`,
    "accent.secondary": `#C4CFDE`,
    "accent.tertiary": `#D5DCBA`,
    "status.success": `#7DB09A`,
    "status.warning": `#C8965A`,
    "status.error": `#C27878`,
    "status.info": `#7A9BB5`
  },
  "Warm Parchment": {
    "surface.primary": `#FFFFFF`,
    "surface.secondary": `#FFFFFF`,
    "surface.tertiary": `#F3F5F7`,
    "surface.inverse": `#000000`,
    "foreground.primary": `#000000`,
    "foreground.secondary": `#666666`,
    "foreground.muted": `#999999`,
    "foreground.inverse": `#FFFFFF`,
    "border.primary": `#000000`,
    "border.subtle": `#EEEEEE`,
    "accent.primary": `#FF9800`,
    "accent.secondary": `#000000`,
    "accent.tertiary": `#E65100`,
    "status.success": `#4CAF50`,
    "status.warning": `#FF9800`,
    "status.error": `#F44336`,
    "status.info": `#2196F3`
  }
};
var radiusThemes = {
  "Basic Roundness": {
    "rounded.none": 0,
    "rounded.xs": 2,
    "rounded.sm": 4,
    "rounded.md": 6,
    "rounded.lg": 8,
    "rounded.xl": 12,
    "rounded.2xl": 16,
    "rounded.3xl": 24,
    "rounded.4xl": 32,
    "rounded.full": 9999
  }
};
var yAt = {
  "Gentle Lift": {
    "shadow.sm": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 1
      },
      blur: 3
    }],
    "shadow.md": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000008`,
      offset: {
        x: 0,
        y: 2
      },
      blur: 4
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000d`,
      offset: {
        x: 0,
        y: 6
      },
      blur: 16
    }],
    "shadow.lg": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000008`,
      offset: {
        x: 0,
        y: 4
      },
      blur: 6
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000012`,
      offset: {
        x: 0,
        y: 16
      },
      blur: 40
    }],
    "shadow.xl": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 8
      },
      blur: 12
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000018`,
      offset: {
        x: 0,
        y: 28
      },
      blur: 72
    }]
  },
  "Sharp Depth": {
    "shadow.sm": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000D`,
      offset: {
        x: 0,
        y: 1
      },
      blur: 8
    }],
    "shadow.md": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000012`,
      offset: {
        x: 0,
        y: 3
      },
      blur: 20
    }],
    "shadow.lg": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000017`,
      offset: {
        x: 0,
        y: 6
      },
      blur: 40
    }],
    "shadow.xl": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000001A`,
      offset: {
        x: 0,
        y: 10
      },
      blur: 64
    }]
  },
  "Soft Cloud": {
    "shadow.sm": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 1
      },
      blur: 2
    }],
    "shadow.md": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000008`,
      offset: {
        x: 0,
        y: 1
      },
      blur: 3
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 4
      },
      blur: 12
    }],
    "shadow.lg": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000008`,
      offset: {
        x: 0,
        y: 2
      },
      blur: 4
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000f`,
      offset: {
        x: 0,
        y: 12
      },
      blur: 32
    }],
    "shadow.xl": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 4
      },
      blur: 8
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000014`,
      offset: {
        x: 0,
        y: 24
      },
      blur: 64
    }]
  },
  "Soft Lift": {
    "shadow.sm": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 1
      },
      blur: 2
    }],
    "shadow.md": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000008`,
      offset: {
        x: 0,
        y: 1
      },
      blur: 3
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 4
      },
      blur: 12
    }],
    "shadow.lg": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000008`,
      offset: {
        x: 0,
        y: 1
      },
      blur: 3
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 8
      },
      blur: 24
    }],
    "shadow.xl": [{
      type: `shadow`,
      shadowType: `outer`,
      color: `#00000008`,
      offset: {
        x: 0,
        y: 1
      },
      blur: 3
    }, {
      type: `shadow`,
      shadowType: `outer`,
      color: `#0000000a`,
      offset: {
        x: 0,
        y: 16
      },
      blur: 48
    }]
  }
};
var bAt = {
  "Abstract Chromatic Gradients": "### Abstract Chromatic Gradients\r\n\r\nLarge-scale, flowing organic forms with curved surfaces that fold and sweep across the composition. Colors transition across 3-5 accent tones, with each surface holding a distinct hue while softly blending into adjacent forms at overlap zones. The composition is always significantly larger than its container, with forms bleeding off multiple edges to imply infinite extension.\r\n\r\nFill specification: Construct a multi-stop gradient with 3–5 color stops sourced from `[accent.primary]`, `[accent.secondary]`, `[accent.tertiary]`, and up to two additional accent tokens. Distribute stops at irregular intervals (not evenly spaced) across the gradient range. Use curved mesh control points (minimum 4) positioned organically — avoid grid-aligned placement — so color regions form soft, folding surfaces rather than linear bands. Set each stop to 90–100% opacity. Blending between adjacent stops should use a smooth ease (cubic interpolation) with no hard edges. No noise, no texture overlay.",
  "Aerial Photography": `### Aerial Photography\r
\r
Large-scale aerial photography showing terrain, coastlines, cities, or water systems from above. Compositions use strong geometry, visible environmental texture, and negative space sufficient for overlaid UI or typography. Framing is structural rather than scenic, with a survey-like top-down or high-oblique perspective.\r
\r
When sourcing: Search "aerial photography," "drone photography," "top-down landscape," "bird's eye view." Filter for top-down or high-oblique angle. Subject keywords: terrain patterns, coastline geometry, urban grid, river delta, agricultural fields, ocean texture. Framing: full-bleed, wide aspect ratio, no visible horizon unless high-oblique. Composition: strong geometric structure, at least 30% negative or low-detail area for text overlay, single dominant color field or repeating pattern. Exclude: close-up shots, people as main subject, text overlays, watermarks, low-altitude eye-level perspective, heavy post-processing filters.`,
  "Architectural Hand Illustrations": `### Architectural Hand Illustrations\r
\r
Line illustrations depicting architectural subjects such as building exteriors, interior spaces, or structural details. Rendered with delicate, varied-weight linework and minimal shading. Compositions are editorially framed with a single focal subject. No fills, no color, no background texture.\r
\r
When generating: "hand-drawn line illustration of an architectural subject, fine ink linework with varied stroke weight, minimal crosshatch shading, single building exterior or interior detail as focal subject, editorial composition with balanced negative space, white or transparent background, no color fill, no text, no labels, no blueprint grid, high resolution"`,
  "Atmospheric Landscape Photography": `### Atmospheric Landscape Photography\r
\r
Landscape photography with visible atmosphere such as fog, mist, overcast light, or distant haze. Deep spatial layering with soft contrast transitions and foreground-to-background separation achieved through atmospheric perspective. Compositions are expansive enough to carry a hero section without becoming busy.\r
\r
When sourcing: Search "foggy landscape," "misty mountains," "haze valley," "overcast terrain," "atmospheric landscape." Filter for wide or ultra-wide compositions. Subject keywords: rolling hills in fog, forest mist, lake haze, mountain layers, coastal fog, open moorland. Framing: wide horizontal format, horizon placed in upper or lower third, at least two visible depth planes. Composition: layered recession from foreground to background, soft tonal gradients, large areas of low-detail atmosphere usable for overlay. Exclude: sunny clear-sky scenes, blue-sky-dominant images, close-ups, macro, people as main subject, saturated sunset/sunrise color, text overlays.`,
  "Candid Lifestyle Photography": `### Candid Lifestyle Photography\r
\r
Warm, naturally-lit photographs of people engaged in everyday activities — reading, conversing, sharing moments. Subjects are shot at close to mid range with shallow to moderate depth of field. Lighting is soft and directional, creating warmth without harsh shadows. Color temperature skews warm. Compositions are candid and unposed, capturing genuine interactions. Images fill their container edge-to-edge with no inset.\r
\r
When sourcing: Search "candid family moment," "warm lifestyle photography," "natural light portrait interaction," "authentic daily life photography." Filter for warm color temperature, soft directional lighting, genuine unposed interactions. Subject keywords: parent-child, couple, friends, reading together, sharing food, casual conversation. Framing: close to mid range, horizontal orientation preferred, subject fills 40-70% of frame. Composition: shallow depth of field, warm tones, visible but not harsh directional light. Exclude: studio lighting, posed/stock-style staging, corporate settings, cold color temperature, heavy post-processing, fashion photography.`,
  "Cartographic Grid Overlay": `### Cartographic Grid Overlay\r
\r
A secondary layer of thin ruled lines arranged in a uniform grid or contour pattern, applied on top of primary imagery. The overlay adds analytical, map-like structure to the composition beneath without competing with foreground content. Lines are evenly spaced and consistent in weight, producing a flat technical register rather than a decorative one.\r
\r
Generation prompt: "Thin grid lines and subtle contour marks on a fully transparent background. Line color \`[accent.primary]\` at 5–15% opacity. Stroke weight 0.5–1px. Uniform spacing at 20–40px intervals. Sparse and precise layout with clean intersections. No text, no labels, no filled shapes, no decorative elements. Output as a seamless overlay layer."`,
  "Cinematic Grain Photography": `### Cinematic Grain Photography\r
\r
Blurred, desaturated photography with visible film grain used as atmospheric background texture rather than focal imagery. Compositions are intentionally soft-focused with muted color grading, creating a cinematic depth-of-field effect. The imagery serves as tonal surface treatment — setting mood without competing for attention.\r
\r
When sourcing: Search "cinematic photography grain," "blurred background texture," "desaturated film photography," "bokeh atmospheric photo." Filter for low-saturation, soft-focus, or intentionally blurred compositions. Subject keywords: out-of-focus urban scenes, abstract light bokeh, soft interior ambience, muted color palette, film grain texture. Framing: full-bleed, wide aspect ratio, no sharp focal point. Composition: uniform tonal range, no high-contrast edges, at least 80% soft or out-of-focus area, single dominant color temperature. Exclude: sharp-focused subjects, high-saturation images, text overlays, watermarks, heavily stylized filters, identifiable faces or products.`,
  "Confetti Sparkle Marks": `### Confetti Sparkle Marks\r
\r
Small scattered accent marks including four-point stars, circles, short strokes, dots, and confetti flecks. Distributed at low density with irregular spacing. Each mark is a simple flat shape with no gradients or outlines. Functions as decorative punctuation, not as a background pattern.\r
\r
When generating: "small scattered accent marks, mix of four-point stars, circles, dots, and confetti flecks, sparse irregular placement across the frame, flat shapes with no gradients, colors limited to [accent.primary] and [accent.secondary], transparent background, no text, no overlapping marks, no dense clusters"`,
  "Editorial Portrait Photography": `### Editorial Portrait Photography\r
\r
Portrait photography with editorial or magazine-level composition. Strong framing with clear subject separation from background and controlled directional lighting. Subject is typically framed from mid-chest up, centered or rule-of-thirds positioned. Enough simplicity around the subject for overlay use.\r
\r
When sourcing: Search "editorial portrait," "magazine portrait," "studio portrait natural light," "portrait clean background." Filter for single-subject, mid-chest-up or tighter framing. Subject keywords: one person, direct or three-quarter face angle, confident posture, neutral or minimal wardrobe. Framing: vertical or square crop preferred, subject occupies 40-70% of frame, shallow to mid depth of field. Composition: clean or softly blurred background, directional lighting with defined shadow, minimal props, negative space on at least one side of subject. Exclude: casual snapshots, busy or cluttered backgrounds, group photos, selfie angle, heavy color filters, stock-photo-style forced smiles, text overlays.`,
  "Fluid Ribbon Gradients": '### Fluid Ribbon Gradients\r\n\r\nLarge-scale, sweeping ribbon-like forms rendered as layered translucent color bands that curve and arc in smooth, continuous motions. Individual bands remain visually distinct while dissolving softly into one another at their edges. The ribbon assembly is always rendered at a scale significantly larger than its container, with forms bleeding off multiple edges. Always sits behind all text and UI elements.\r\n\r\nGeneration prompt: "Sweeping ribbon-like translucent color bands curving and arcing in smooth continuous motions. Use 3–4 accent colors: `[accent.primary]`, `[accent.secondary]`, `[accent.tertiary]`, and optionally a fourth accent tone. Bands overlap with soft dissolving edges where they meet. Each ribbon at 70–90% opacity. Large scale composition cropped at the frame edges. Smooth arcs, no sharp corners. No text, no objects, no noise, no texture overlay. Output as a background fill layer."',
  "Heritage Detail Photography": `### Heritage Detail Photography\r
\r
Photography of architectural details, natural materials, or built-environment surfaces that show construction history and craft. Subjects include stonework, joinery, patina on metal, woven textiles, or aged wood grain. Natural directional lighting, shallow-to-mid depth of field with soft background separation, full-bleed or large-scale compositions. The image functions as a texture-rich surface rather than an informational subject.\r
\r
When sourcing: Search "architectural detail," "stone texture close-up," "wood grain detail," "metal patina," "handcraft texture," "heritage material," "artisan surface." Filter for detail or mid-range framing, natural light. Subject keywords: stonework, brick, timber joinery, wrought iron, hand-woven textile, ceramic glaze, aged plaster, leather, terracotta. Framing: tight to mid-range, filling the frame with material surface, shallow or mid depth of field. Composition: single material or surface as dominant subject, directional natural light creating shadow and relief, organic irregularity visible, full-bleed capable. Exclude: modern interiors, digital screens, plastic surfaces, people as main subject, machine-uniform textures, text overlays, heavily styled flat-lay arrangements.`,
  "Hospitality Interior Photography": `### Hospitality Interior Photography\r
\r
Architectural interior photography of hospitality spaces such as lounges, hotel lobbies, restaurants, or communal environments. Material variety and spatial depth with a composed, design-forward point of view. Framing shows at least two spatial planes (foreground surface and background architecture). Wide or medium-wide focal lengths preferred.\r
\r
When sourcing: Search "hotel lobby interior," "restaurant interior design," "lounge architecture," "boutique hotel interior," "hospitality space." Filter for wide-angle or medium-wide compositions, architectural framing. Subject keywords: lobby seating area, dining room, bar interior, hotel corridor, lounge with furniture, reception area, communal space. Framing: wide or medium-wide angle, camera at standing or seated eye level, straight verticals (corrected perspective). Composition: at least two depth planes visible (foreground furniture/surface and background wall/window), multiple materials in frame (wood, stone, fabric, glass, metal), directional or ambient window light. Exclude: residential interiors, close-up product shots, people as main subject, empty featureless rooms, overhead flat-lay, text overlays, real estate listing-style wide-angle distortion.`,
  "Landscape Photography": `### Landscape Photography\r
\r
Wide landscape photography used as a large-format stage image. Strong horizon control with clear foreground-to-background depth separation. Expansive composition with a defined horizon line in the upper or lower third, leaving usable space for UI or typography.\r
\r
When sourcing: Search "wide landscape," "scenic vista," "panoramic landscape," "horizon landscape," "open terrain." Filter for horizontal format, visible horizon line. Subject keywords: mountain range, open field, lake shore, desert expanse, rolling hills, coastline, prairie. Framing: wide horizontal, horizon placed in upper or lower third of frame, foreground element anchoring the bottom edge. Composition: three-plane depth (foreground, midground, background), strong horizon line, at least 30% of frame as sky or ground usable for text overlay, balanced left-right weight. Exclude: aerial/drone perspective, portrait orientation, urban scenes, people as main subject, heavy HDR processing, text overlays, night sky or astrophotography.`,
  "Lifestyle Workspace Photography": `### Lifestyle Workspace Photography\r
\r
Photography of people or spaces in a creative or professional work setting. Natural light with tactile materials (wood, paper, fabric, ceramic) and candid editorial framing that includes human presence or evidence of activity. The composition shows a real environment with enough depth and negative space to function as a background or hero image.\r
\r
When sourcing: Search "creative workspace," "studio environment people," "office natural light," "designer at work," "professional workspace lifestyle." Filter for natural light, candid or semi-candid framing. Subject keywords: person at desk, hands working on craft, laptop and notebook, studio tools, workshop bench, co-working space, architect at drafting table. Framing: medium to medium-wide, eye-level or slightly above, subject in context of environment. Composition: human figure or hands-in-activity as focal point, surrounding workspace visible, natural window light as primary source, tactile materials in frame, enough depth or soft-focus area for text overlay. Exclude: posed corporate headshots, empty rooms without activity evidence, pure product shots on white background, overhead flat-lay, text overlays, stock-photo-style thumbs-up or handshake poses.`,
  "Liquid Glass Swirls": "### Liquid Glass Swirls\r\n\r\nLarge-scale, fluid organic forms with curved surfaces that twist and loop into tight swirl formations. Colors use `[accent.primary]` and `[accent.secondary]` with deep shadow regions and bright highlight regions creating strong volumetric contrast. The composition is always larger than its container, with forms bleeding off edges.\r\n\r\nFill specification: Construct a mesh gradient with 5–7 color stops. Use lighter tints of `[accent.primary]` and `[accent.secondary]` for highlight regions and darker shades of the same tokens for shadow regions — the high-contrast volumetric effect comes from the stop color values themselves. Place 3–5 mesh control points with tight curved distortion, warping interpolation paths into spiral/swirl trajectories rather than smooth radial falloff. Each control point should pull color regions into looping forms with a minimum curvature radius of ~5% of the container width. Set all stops to 100% opacity. Layer a second fill using `[accent.primary]` at 15–25% opacity to deepen shadow zones. No texture overlay.",
  "Mesh Cloud Gradients": "### Mesh Cloud Gradients\r\n\r\nLarge-scale, organic mesh gradients that blend `[accent.primary]` and `[accent.secondary]` into soft, diffused formations with variable density. The gradients are always larger than their container, bleeding off edges to read as a slice of a larger field. Maintains sufficient contrast with `[foreground.primary]` to never compete with text or UI elements.\r\n\r\nFill specification: Construct a mesh gradient with 4–6 control points distributed in an irregular, non-grid pattern across the fill area. Assign each control point either `[accent.primary]` or `[accent.secondary]`, alternating to avoid clustering of the same token. Set the interpolation radius for each control point to 40–60% of the container width to produce wide, diffused blending zones (cloud-like topology with no sharp color boundaries). Set all control points to 85–100% opacity. No noise, no texture overlay.",
  "Neon Streak Overlay": "### Neon Streak Overlay\r\n\r\nHorizontal blurred streaks of light that cross the composition at irregular vertical positions and angles (5-15° from horizontal). Each streak carries a single accent hue at 40-70% opacity with a wide gaussian blur (30-60px radius). Streaks vary in length (40-100% of container width) and thickness (2-8px before blur). They are always positioned behind content layers, never intersecting text or interactive elements. 3-6 streaks per composition.\r\n\r\nFill specification: Draw 3-6 horizontal lines at irregular vertical positions across the composition. Assign each line a color from `[accent.primary]`, `[accent.secondary]`, or `[accent.tertiary]`. Set stroke width to 2-8px. Apply gaussian blur of 30-60px radius. Set opacity to 40-70%. Rotate each streak 5-15° from horizontal with random direction. Streaks should not cluster — minimum 80px vertical separation between streak centers. No texture overlay, no noise.",
  "Ornamental Brand Icon": `### Ornamental Brand Icon\r
\r
A single symmetrical emblem used as a decorative section marker or brand accent. Constructed from geometric or heritage-inspired forms such as compass arcs, mirrored strokes, or radial patterns. Minimal detail, readable at small scale. Rendered as a monochrome mark or stroke outline.\r
\r
When generating: "single symmetrical ornamental emblem, geometric heritage-inspired form, constructed from compass arcs and mirrored strokes, minimal detail, monochrome fill using [accent.primary], centered composition on transparent background, no text, no additional icons, no gradients, scalable to small sizes"`,
  "Painterly Scene Illustration": '### Painterly Scene Illustration\r\n\r\nA detailed, full-bleed digital painting depicting an environmental scene with human figures, natural elements (trees, flowers, water), and architectural or urban elements in the background. The painting style is rich and layered with visible brushwork, soft color gradients between elements, and atmospheric perspective (background elements fade and blur). Figures are rendered at mid-distance — recognizable but not portrait-detailed. The scene occupies the full container and bleeds off all edges.\r\n\r\nWhen generating: "A wide-format digital painting of an outdoor scene — a park or garden setting with [surface elements: grass, paths, trees, flowers] in the foreground, human figures at mid-distance engaged in casual activities [walking, reading, conversing], and [urban/architectural elements: buildings, bridges, skyline] visible in the soft-focus background. Color palette uses `[accent.primary]` for shadow tones, `[accent.secondary]` for vegetation and highlights, `[accent.tertiary]` for sky and atmospheric glow. Painterly brushwork, atmospheric perspective, warm directional lighting from one side. No text, no UI elements, no sharp digital edges."',
  "Pixel Art Accent": '### Pixel Art Accent\r\n\r\nA single object or motif rendered in a deliberate 8-bit pixel-art style — each "pixel" is a visible square. The subject is a natural or organic form (flower, plant, simple object) rendered with a limited color palette of 4-8 colors. Sized as a secondary visual element (~20-30% of container width), positioned adjacent to text as a visual anchor. Transparent background. No anti-aliasing — hard pixel edges only.\r\n\r\nWhen generating: "A single [natural object: flower, plant, fruit, leaf] rendered in pixel art style on a transparent background. Use an 8x8 or 16x16 pixel grid per element. Color palette limited to 4-8 colors derived from `[accent.primary]`, `[accent.secondary]`, `[accent.tertiary]`, and their tints. Hard pixel edges, no anti-aliasing, no gradients within pixels. The object should be centered and clearly recognizable despite the low-resolution rendering style."',
  "Pixel Grid Illustration": `### Pixel Grid Illustration\r
\r
Low-opacity geometric shapes rendered in a blocky, pixel-art style that fill the background of a saturated surface zone. Shapes include hearts, arrows, abstract forms, and simple geometric patterns. All shapes are constructed on a visible grid (each "pixel" being a small square). Rendered at 8-15% opacity in a single tone (typically \`[foreground.inverse]\`). The shapes are scattered irregularly but never overlap text or interactive elements.\r
\r
When generating: "A set of simple pixel-art icons and geometric shapes on a transparent background, rendered in white at low opacity. Shapes include: small hearts, directional arrows, abstract cross patterns, simple star forms. Each shape is built from square pixels on an 8x8 or 16x16 grid. Scatter irregularly across a wide canvas with generous spacing. No gradients, no anti-aliasing, sharp pixel edges only."`,
  "Prismatic Cell Overlay": "### Prismatic Cell Overlay\r\n\r\nClusters of semi-transparent, rectangular shapes arranged in loose grid-like formations that flank or border the primary content zone. Each rectangle carries a distinct hue at 15-30% opacity, creating a layered, translucent effect. Rectangles vary in size but maintain consistent right angles. The clusters are always positioned at the lateral edges of the composition, never centered, and never overlap text or primary action elements.\r\n\r\nFill specification: Construct 8-15 rectangles per cluster in a loose grid arrangement. Assign each rectangle a color from `[accent.primary]`, `[accent.secondary]`, `[accent.tertiary]`, or tinted variants of `[surface.primary]`. Set opacity to 15-30% per rectangle. Rectangles should vary in width (40-120px) and height (20-80px) with 4-12px gaps. Position clusters at 0-10% from container edges, vertically centered within the primary content zone. No blur, no rotation, sharp corners only.",
  "Product Still Photography": `### Product Still Photography\r
\r
Product objects arranged in a sculptural, balanced composition against a dark or neutral ground. Studio-controlled lighting creates selective highlights and soft shadows that emphasize form and material texture. Objects are shot from a slightly elevated angle with full depth of field. The arrangement fills the frame with deliberate negative space. Color temperature is neutral to warm. No lifestyle context — pure product focus.\r
\r
When sourcing: Search "product still life photography," "studio product arrangement," "sculptural product composition," "dark background product photography." Filter for controlled studio lighting, deliberate composition, dark or neutral backgrounds. Subject keywords: supplements, capsules, objects, materials, texture. Framing: slightly elevated angle, full depth of field, centered or asymmetric composition filling 50-80% of frame. Composition: balanced arrangement of multiple objects, selective highlights, visible material texture, soft shadows on surface. Exclude: lifestyle context, human hands, bright backgrounds, flat lay, cluttered arrangement, harsh lighting.`,
  "Storybook Character Illustrations": `### Storybook Character Illustrations\r
\r
Character illustrations with simple rounded forms, uniform stroke weight, and visible paper or pencil texture. Figures use flat or lightly shaded fills in a limited color palette. Poses are simple and static. No background detail beyond the character and minimal ground reference.\r
\r
When generating: "hand-drawn character illustration, simple rounded body shapes, uniform stroke weight, visible pencil or paper texture, flat color fills using [accent.primary] and [accent.secondary], simple static pose, single character centered in frame, transparent or flat background, no text, no props, no detailed environment"`,
  "Technical Construction Overlay": `### Technical Construction Overlay\r
\r
A secondary layer of sparse geometric construction marks—arcs, measurement guide lines, and small annotation indicators—applied on top of primary imagery. The marks read as analytical augmentation rather than decoration, lending a study-like, diagrammatic quality to the composition beneath. Placement is intentional and uneven, concentrated away from areas occupied by text or interactive UI elements.\r
\r
Generation prompt: "Thin geometric arcs and straight measurement guide lines with small annotation tick marks on a fully transparent background. Monochrome line color \`[accent.primary]\` at 10–20% opacity. Stroke weight under 1px. Sparse, asymmetric placement with generous empty space between marks. No text, no labels, no filled shapes, no heavy grids. Output as a seamless overlay layer."`
};
var xAt = {
  fonts: {
    options: `Anton.Funnel Sans.Geist.Geist Mono.IBM Plex Mono.Inter.Newsreader.Playfair Display.Archivo.Archivo Black.Ballet.Barlow Condensed.Big Shoulders.Bodoni Moda.Bricolage Grotesque.Caveat.Chakra Petch.Cormorant Garamond.Cormorant Infant.DM Sans.Dela Gothic One.Fahkwang.Familjen Grotesk.Fragment Mono.Fraunces.Gwendolyn.Hanken Grotesk.Instrument Sans.Instrument Serif.Italiana.Karla.Manrope.Martian Mono.Oswald.Outfit.Public Sans.Red Hat Display.Schibsted Grotesk.Silkscreen.Space Grotesk.Syne.Unbounded.VT323.Alata.Azeret Mono.Berkshire Swash.Bodoni Moda SC.Bungee.Caprasimo.Chivo.Darker Grotesque.Geologica.Goldman.Golos Text.Hubot Sans.IBM Plex Sans.Inconsolata.Mona Sans.Orbitron.Petrona.Rajdhani.Rubik Mono One.Saira.Share Tech Mono.Sofia Sans.Sometype Mono.Space Mono.Tenor Sans.Titillium Web.Urbanist.Winky Sans.Wix Madefor Text.Zilla Slab`.split(`.`)
  },
  colors: {
    options: Object.keys(colorThemes),
    presets: colorThemes
  },
  roundness: {
    options: Object.keys(radiusThemes),
    presets: radiusThemes
  },
  elevation: {
    options: Object.keys(yAt),
    presets: yAt
  },
  "imagery.decorative": {
    options: Object.keys(bAt)
  }
};
function SAt(e) {
  let t = xAt[e.source];
  return t ? e.options ? t.options.filter(t => e.options.includes(t)) : t.options : [];
}

function CAt(e) {
  let t = {};
  if (e.parameters) for (let [n, r] of Object.entries(e.parameters)) t[n] = {
    source: r.source,
    options: SAt(r)
  };
  return t;
}

function wAt(e, t) {
  let n = {
    ...t
  };
  for (let [t, r] of Object.entries(e)) {
    if (n[t]) continue;
    let e = SAt(r);
    e.length === 1 && (n[t] = e[0]);
  }
  return n;
}

function TAt(e, t) {
  let n = new Set(Object.keys(e));
  for (let e of Object.keys(t)) if (!n.has(e)) throw Error(`Unknown param: "${e}". Valid params: ${[...n].join(`, `)}`);
  for (let [n, r] of Object.entries(e)) {
    let e = t[n];
    if (e == null) continue;
    let i = SAt(r);
    if (i.length > 0 && !i.includes(e)) throw Error(`Invalid value "${e}" for param "${n}". Valid values: ${i.join(`, `)}`);
  }
}

function EAt(e, t) {
  let n = [e.content, ``];
  if (!e.parameters) return n.join(`
`).trim();
  TAt(e.parameters, t);
  let r = wAt(e.parameters, t),
    i = [],
    a = {};
  for (let [t, o] of Object.entries(e.parameters)) if (o.source === `fonts`) i.push(t);else if (o.source === `imagery.decorative`) {
    let e = r[t];
    e && bAt[e] && n.push(`## ${t}`, ``, bAt[e], ``);
  } else xAt[o.source]?.presets && (a[o.source] || (a[o.source] = {
    label: t,
    keys: []
  }), o.keys && a[o.source].keys.push(...o.keys));
  if (i.length > 0) {
    let e = false;
    for (let t of i) {
      let i = r[t];
      i && (e ||= (n.push(`## Typography`, ``), true), n.push(`${t}: ${i}`));
    }
    e && n.push(``);
  }
  for (let [e, t] of Object.entries(a)) DAt(e, t.label, t.keys, r, n);
  return n.join(`
`).trim();
}

function DAt(e, t, n, r, i) {
  let a = xAt[e]?.presets;
  if (!a) return;
  let o = r[t];
  if (!o) return;
  let s = a[o];
  if (!s) return;
  let c = [];
  for (let e of n) {
    let t = s[e];
    t != null && OAt(c, e, t);
  }
  if (c.length > 0) {
    i.push(`## ${t}`, ``), e === `colors` && i.push(`Optional color reference: these values are suggestions, not required colors. Choose the final palette for the product; replace any or all hues when it improves the identity. Use beige, cream, ivory, tan or warm off-white grounds only when the subject, the request or the brand calls for them.`, ``), i.push("```yaml");
    for (let e of c) i.push(e);
    i.push("```", ``);
  }
}

function OAt(e, t, n) {
  if (typeof n == `string`) e.push(`${t}: "${n}"`);else if (typeof n == `number`) e.push(`${t}: ${n}`);else if (Array.isArray(n)) {
    e.push(`${t}:`);
    for (let t of n) e.push(`  - { ${kAt(t)} }`);
  }
}

function kAt(e) {
  return Object.entries(e).map(([e, t]) => AAt(e, t)).join(`, `);
}

function AAt(e, t) {
  return typeof t == `object` && t ? `${e}: { ${Object.entries(t).map(([e, t]) => `${e}: ${t}`).join(`, `)} }` : typeof t == `string` ? `${e}: "${t}"` : `${e}: ${t}`;
}

function jAt(e) {
  let t = [`## Styles`, ``];
  for (let [n, r] of Object.entries(e)) {
    let e = `- "${n}"`;
    r.description && (e += `: ${r.description}`), t.push(e);
  }
  return t.join(`
`);
}

function MAt(e) {
  let t = [`## Required arguments`, ``, `Call get_style again and fill in all arguments from the options below:`, ``],
    n = [],
    r;
  for (let [i, a] of Object.entries(e)) if (a.source === `fonts`) n.push(i), r = a.options;else {
    t.push(`"${i}":`);
    for (let e of a.options) t.push(`  - ${e}`);
    t.push(``);
  }
  if (n.length > 0 && r) {
    t.push(`Use a reading face for captions and controls. Reserve handwriting for a short note or signature.`), t.push(`${n.map(e => `"${e}"`).join(`, `)} (each one of):`);
    for (let e of r) t.push(`  - ${e}`);
    t.push(``);
  }
  return t.join(`
`);
}

function NAt(e) {
  if (!e.name) return `# Available Styles\n\nFor a new design, call get_style with a name before placing the content. Choose the style for how its composition can show this subject to this audience. Adapt it to the brief and any existing brand.\n\n${jAt(designStyles)}`;
  let t = designStyles[e.name];
  if (!t) throw Error(`Unknown style: "${e.name}". Valid names: ${Object.keys(designStyles).join(`, `)}`);
  return !e.params && t.parameters ? MAt(CAt(t)) : EAt(t, e.params ?? {});
}

async function PAt(e, t, {
  name: n,
  images: r
}) {
  if (r.length === 0) throw Error(`The screenshot produced no images.`);
  let i = r.map(e => ({
      id: SceneGraph.createUniqueID(),
      type: `rectangle`,
      width: e.width,
      height: e.height,
      fill: [{
        type: `color`,
        color: `#ffffff`
      }, {
        type: `image`,
        url: e.fileURI,
        mode: `cover`
      }]
    })),
    a = n || `Screenshot`,
    o;
  o = i.length === 1 ? {
    ...i[0],
    name: a
  } : {
    id: SceneGraph.createUniqueID(),
    type: `frame`,
    name: a,
    layout: `vertical`,
    width: Math.max(...r.map(e => e.width)),
    height: r.reduce((e, t) => e + t.height, 0),
    children: i
  };
  let s = e.scenegraph.beginUpdate();
  if (!s) throw Error(`The document is read-only.`);
  try {
    let n = e.scenegraph.findEmptySpaceOnCanvas(t, o.width, o.height, 40, `right`);
    o.x = n.x, o.y = n.y;
    let r = e.fileManager.insertNodes(s, n.parent, void 0, [o], e => {
      throw Error(e);
    });
    return e.scenegraph.commitBlock(s, {
      undo: true
    }), t === e.activePage && e.camera.ensureVisible(r[0].getWorldBounds(), {
      animate: true
    }), {
      nodeId: r[0].id
    };
  } catch (t) {
    throw e.scenegraph.rollbackBlock(s), t;
  }
}

async function FAt(e, t, n) {
  if (t.scenegraph.isReadonly) return {
    success: false,
    error: `The document is read-only.`
  };
  let r = t.documentManager.document.getPage(n.pageId);
  if (r == null) return {
    success: false,
    error: `There is no page '${n.pageId}'. Pages() in execute lists the pages.`
  };
  let {
      serialized: i,
      url: a
    } = await e.request(`fetch-website-import`, {
      url: n.url
    }, _n.import_website),
    o = await cmt(t, r, Jn(i)),
    s = o.warnings.length > 0 ? ` Warnings: ${o.warnings.join(` `)}` : ``;
  return {
    success: true,
    error: ``,
    result: {
      message: `Imported ${a} onto the canvas as editable layers. The imported frame's id is "${o.rootId}".${s}`
    }
  };
}

async function IAt(e, t) {
  return e.request(`read-skill-file`, t.path ?? `SKILL.md`);
}

function LAt({
  sceneManager: e,
  agentId: t,
  patterns: n,
  nodeIds: r,
  includePathGeometry: i,
  resolveVariables: a,
  resolveInstances: o,
  readDepth: s,
  searchDepth: c,
  parentId: l
}) {
  e.scenegraph.updateLayout();
  let u = [];
  if (l) {
    let t = e.scenegraph.getNodeByPath(l);
    t && u.push(t);
  } else for (let t of e.documentManager.documents.values()) for (let e of t.pages) u.push(e);
  if (u.length === 0) throw Error(`No node with id '${l}'!`);
  let d = [];
  if (n) for (let e of n) {
    let {
        type: t,
        name: n,
        reusable: r
      } = e,
      i = n ? new RegExp(n, `i`) : void 0,
      a = (e, n) => {
        if (!(n === 0 || e.prototype?.node && e.id === e.prototype.node.id)) {
          t !== void 0 && e.type !== t || i !== void 0 && !e.properties.resolved.name?.match(i) || r !== void 0 && e.reusable !== r || d.push(e);
          for (let t of e.children) a(t, n && n - 1);
        }
      };
    for (let e of u) for (let t of e.children) a(t, c);
  }
  for (let t of r ?? []) {
    let n = e.scenegraph.getNodeByPath(t);
    if (!n) throw Error(`No node with id '${t}'!`);
    d.push(n);
  }
  n && n.length !== 0 || r && r.length !== 0 || (d = u.flatMap(e => e.children));
  let f = [],
    p = d.map(t => (t.page?.document?.id ?? f.push(t), Xb(t, {
      baseURI: e.documentManager.document.uri,
      maxDepth: s,
      includePathGeometry: i,
      resolveVariables: a,
      resolveInstances: o
    })));
  return e.skiaRenderer.addFlash({
    nodes: f,
    cursorAction: EC.Read,
    agentId: t,
    longHold: true
  }), p;
}

function RAt({
  sceneManager: e,
  agentId: t,
  maxDepth: n,
  parentId: r,
  problemsOnly: i
}) {
  e.scenegraph.updateLayout();
  let a = e.scenegraph.getNodeByPath(r);
  if (!a) throw Error(`Failed to find a node with id ${r}`);
  let o = (e, t, n) => {
    let {
        bounds: r,
        problems: i
      } = Ekt(e),
      a = {
        id: e.path,
        x: r.x,
        y: r.y,
        width: r.width,
        height: r.height
      };
    return i && (a.problems = i), e.properties.resolved.rotation && (a.rotation = rb(e.properties.resolved.rotation)), e.children.length !== 0 && (a.children = t === void 0 || t > 0 ? e.children.map(e => o(e, t && t - 1, n)).filter(Boolean) : `...`), n && !a.problems && (t === 0 || (a.children ?? []).length === 0) ? void 0 : a;
  };
  e.skiaRenderer.addFlash({
    nodes: a.children,
    cursorAction: EC.Read,
    agentId: t,
    longHold: true
  });
  let s;
  return a.isPage ? (s = a.children.map(e => o(e, n, i)).filter(Boolean), i && s.length === 0 && (s = `No layout problems.`)) : (s = o(a, n, i), i && !s && (s = `No layout problems.`)), s;
}

function zAt(e) {
  return {
    success: true,
    result: {
      message: e ? `Extra agents spawned successfully. Continue your independent design. The other agents will finish their own designs — DO NOT verify or edit their work!` : `Extra agents spawned successfully. Your work is now to finish the last part of the split work. The other agents will finish the rest of the work, DO NOT verify their design!`
    },
    error: ``
  };
}

var BAt = class {
  constructor(e) {
    this.sceneManager = e, this.spawnedCountsByToolCallId = new Map();
  }
  async process({
    input: e,
    chatManager: t
  }) {
    let n = this.spawnedCountsByToolCallId.get(e.id) ?? 0,
      r = e.config ?? [],
      i = e.partial ? r : r.slice(n),
      {
        prompt: a,
        files: o
      } = t?.getPromptForConversation(e.conversationId) ?? {},
      s = t?.getParallelAgentProfiles(e.conversationId),
      c = !!s;
    if (e.partial) this.spawnedCountsByToolCallId.set(e.id, n + i.length);else if (this.spawnedCountsByToolCallId.delete(e.id), n > 0 && i.length === 0) return zAt(c);
    if (i.length === 0) return zAt(c);
    let l = s?.length ?? n + i.length + 1,
      u = n;
    for (let n of i) {
      let r = [],
        i;
      if (n.containerNodes && n.containerNodes.length > 0) {
        let e = LAt({
          sceneManager: this.sceneManager,
          nodeIds: n.containerNodes,
          readDepth: 3,
          includePathGeometry: false,
          resolveInstances: false,
          resolveVariables: false
        });
        i = `We already started examining the target node and the overall document structure to understand what we are working with so we can start designing immediately:\n\nCurrent data of nodes with IDs \`${n.containerNodes.join("`, `")}\` (depth 3). Calling \`Get\` in \`execute\` for these nodes is not necessary anymore.\n\n\`\`\` json\n${JSON.stringify(e)}\n\`\`\`\n\n`;
        for (let e of n.containerNodes) {
          let t = RAt({
            sceneManager: this.sceneManager,
            maxDepth: 1,
            parentId: e
          });
          i += `Current layout (computed bounds, depth 1) of node with ID \`${e}\`. Reading this node's resolved layout via \`Get\` is not necessary anymore.\n\n\`\`\` json\n${JSON.stringify(t)}\n\`\`\`\n`;
        }
      }
      r.push({
        name: `variables`,
        content: `Variables and themes of the document (result of \`GetVariables()\`). Calling \`GetVariables\` in \`execute\` is not necessary anymore.\n\n${JSON.stringify(Tkt(this.sceneManager))}`
      });
      let c = u + 2,
        d = s?.[u + 1],
        f,
        p;
      !n.prompt && a ? (f = Dwt(a, c, l, n.containerNodes ?? []), p = a) : f = `${n.containerNodes?.length ? `Create the following design task in the \`${n.containerNodes.join("`, `")}\` nodes.` : ``}

  Task:
  ${n.prompt}`;
      let m = r.map(e => ({
        type: `text`,
        name: e.name,
        content: e.content,
        hidden: true
      }));
      t?.sendMessage({
        prompt: f,
        displayText: p,
        agentProfile: d,
        subagent: true,
        files: [...(o ?? []), ...m],
        parentConversationId: e.conversationId,
        userMessageExtension: i
      }), u++;
    }
    return zAt(c);
  }
};
var VAt = `new-design.md`;
function HAt(e, t) {
  switch (e.type) {
    case `new`:
      return {
        kind: Ti.New,
        fileName: _a(e.canvasName),
        location: t
      };
    case `existing`:
      if (!e.canvasUri) throw Error(`type "existing" needs canvasUri, the URI of the .pen document to open.`);
      return {
        kind: Ti.Existing,
        uri: e.canvasUri
      };
    case `chat`:
    case `browser`:
    case void 0:
      return;
    default:
      {
        let t = e.type;
        throw Error(`Unknown type: ${JSON.stringify(t)}`);
      }
  }
}

async function UAt(e, t, n) {
  let r = await e.request(`attach-document`, t);
  if (!(await n.documentOpened())) throw Error(`${r.fileURI} could not be opened, so there is no canvas to work on. Don't change the document. Tell the user it failed to open.`);
  return `The canvas is open on \`${r.fileURI}\`.`;
}

async function WAt(e, t, n) {
  if (n.hasDocument) return "This chat already has a canvas. Read it with `Get` in `execute`.";
  let r = HAt(t, n.canvasLocation);
  if (!r) throw Error(`type must be "new" or "existing".`);
  return `${await UAt(e, r, n)} Before reading or changing it, load \`pen-schema.md\` and \`execute.md\` with \`read_skill\`, unless you already have them.`;
}

async function GAt(e, t, n) {
  let r = [],
    i = n.hasDocument ? void 0 : HAt(t, n.canvasLocation);
  i && r.push(await UAt(e, i, n)), t.type === `browser` && (n.openBrowser(), r.push("The browser sidebar is open. Drive it with the `browser` tool, without `nodeId`. If browser is not supported and you dont have the `browser` tool, nothing happened."));
  let a = async t => {
      try {
        return `<path>${t}</path>\n<content>${await e.request(`read-skill-file`, t)}</content>`;
      } catch {
        return `<path>${t}</path>\nNot found. Use a path from the SKILL.md quick reference.`;
      }
    },
    o = t.direction?.trim(),
    s = [...new Set(t.skills ?? [])].filter(e => !(o && e === VAt));
  if (r.push(...(await Promise.all(s.map(a)))), o) {
    let n = (t.outline ?? []).map(e => e.trim()).filter(e => e !== ``),
      i = await e.request(`read-skill-file`, VAt).catch(() => void 0);
    r.push([`Direction: ${o}`, ...(n.length > 0 ? [`Outline:\n${n.map((e, t) => `${t + 1}. ${e}`).join(`
`)}`] : []), ...(i ? [i.trim()] : [])].join(`

`));
  }
  return (t.style || o) && r.push(NAt({})), r.join(`

`) || `Nothing loaded.`;
}

function KAt(e) {
  let t = e?.replace(/[*_`#"“”]+/g, ``).replace(/[.!?:;,。！？：；，]+$/u, ``).replace(/\s+/g, ` `).trim();
  return t && t.length <= 80 ? t : void 0;
}

function bO(e, t) {
  let n = t?.getModelForConversation(e.conversationId),
    r = {
      modelID: n,
      agentType: n ? pn(n).agentType : void 0
    };
  return e.source === `webmcp` || e.source === `embed` ? {
    ...r,
    source: e.source,
    clientName: e.clientName
  } : e.conversationId && e.conversationId !== `` ? {
    ...r,
    source: `integrated`
  } : {
    ...r,
    source: `external-mcp`,
    clientName: e.clientName
  };
}


export { BAt, FAt, GAt, IAt, KAt, NAt, PAt, WAt, bO };
