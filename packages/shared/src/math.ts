export function clamp(min: number, value: number, max: number): number {
  return Math.min(Math.max(value, min), max);
}

export function easeOutCubic(t: number): number {
  return 1 - (1 - t) ** 3;
}

export function minimumJerk(
  start: number,
  startSlope: number,
  end: number,
  t: number,
): number {
  const t2 = t * t;
  const t3 = t2 * t;
  const t4 = t3 * t;
  const t5 = t4 * t;

  return (
    (1 - 10 * t3 + 15 * t4 - 6 * t5) * start +
    (t - 6 * t3 + 8 * t4 - 3 * t5) * startSlope +
    (10 * t3 - 15 * t4 + 6 * t5) * end
  );
}

export function minimumJerkDerivative(
  start: number,
  startSlope: number,
  end: number,
  t: number,
): number {
  const t2 = t * t;
  const t3 = t2 * t;
  const t4 = t3 * t;

  return (
    (-30 * t2 + 60 * t3 - 30 * t4) * start +
    (1 - 18 * t2 + 32 * t3 - 15 * t4) * startSlope +
    (30 * t2 - 60 * t3 + 30 * t4) * end
  );
}

export function quarticBump(t: number): number {
  const oneMinus = 1 - t;
  return 16 * t * t * oneMinus * oneMinus;
}

export function quarticBumpDerivative(t: number): number {
  return 32 * t * (1 - t) * (1 - 2 * t);
}

export interface Spring {
  x: number;
  y: number;
  velocityX: number;
  velocityY: number;
}

export function stepCriticallyDampedSpring(
  spring: Spring,
  goalX: number,
  goalY: number,
  stiffness: number,
  dt: number,
): void {
  const decay = Math.exp(-stiffness * dt);

  const offsetX = spring.x - goalX;
  const pullX = (spring.velocityX + stiffness * offsetX) * dt;
  spring.x = goalX + (offsetX + pullX) * decay;
  spring.velocityX = (spring.velocityX - stiffness * pullX) * decay;

  const offsetY = spring.y - goalY;
  const pullY = (spring.velocityY + stiffness * offsetY) * dt;
  spring.y = goalY + (offsetY + pullY) * decay;
  spring.velocityY = (spring.velocityY - stiffness * pullY) * decay;
}

export function isSpringAtRest(
  spring: Spring,
  goalX: number,
  goalY: number,
  distance: number,
  speed: number,
): boolean {
  return (
    Math.abs(spring.x - goalX) < distance &&
    Math.abs(spring.y - goalY) < distance &&
    Math.abs(spring.velocityX) < speed &&
    Math.abs(spring.velocityY) < speed
  );
}
