import { vibrator } from '@kit.SensorServiceKit';

export class HapticService {
  async vibrate(ms: number): Promise<void> {
    try {
      await vibrator.startVibration({
        type: 'time',
        duration: ms
      }, {
        id: 0,
        usage: 'alarm'
      });
    } catch (e) {
      console.error('vibration error', JSON.stringify(e));
    }
  }
  dot(): void { void this.vibrate(60); }
  dash(): void { void this.vibrate(180); }
  gap(ms: number = 120): Promise<void> { return new Promise(res => setTimeout(res, ms)); }
  ok(): void { void this.vibrate(220); }
  nok(): void { void this.vibrate(80); setTimeout(() => { void this.vibrate(80); }, 140); }
}