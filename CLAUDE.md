# UFO Deluxe - Project Instructions

## Overview

UFO Deluxe is a single-file browser game where players pilot a UFO to abduct cows. The entire game is contained in `ufo-deluxe.html` with embedded CSS, JavaScript, and audio.

## Architecture

- **Single file**: Everything is in `ufo-deluxe.html` - no external dependencies
- **Embedded audio**: Cow moo sound is base64-encoded MP3 embedded in the HTML
- **CSS animations**: UFO lights, cow walking, starfield twinkling
- **Web Audio API**: Background UFO hum synthesized in real-time

## Key Components

### Audio System
- iOS requires user gesture to unlock audio - handled via multiple event listeners
- Background music uses Web Audio API oscillators
- Cow moo is an embedded MP3 played via HTML5 Audio element
- Volume control with mute toggle

### Game Mechanics
- 15 cows to abduct
- Cows speed up as fewer remain (panic multiplier)
- Beam activated by tapping/clicking the UFO
- Victory sequence with fireworks and planet reveal

### Mobile Support
- Touch controls for UFO movement
- Safe area insets for notched devices (iPhone, iPad)
- Viewport fit cover for fullscreen feel

## Deployment

### Local Development
```bash
./serve.sh  # Starts Python HTTP server on port 8888
```

### Production
Currently served via Tailscale funnel from toddhome.local:
- Internal: http://toddhome.local:8888/ufo-deluxe.html
- External: https://toddhome.tail40866c.ts.net/ufo-deluxe.html

To deploy changes:
```bash
scp ufo-deluxe.html toddhome@toddhome.local:~/ufogame/
```

## Testing Checklist

- [ ] Desktop Chrome/Firefox/Safari - all features work
- [ ] iPhone Safari - audio plays on tap, touch controls work
- [ ] iPad Safari - same as iPhone, safe areas respected
- [ ] Cows speed up as count reduces
- [ ] Victory screen appears when all cows abducted
- [ ] Restart works correctly

## Audio Credits

- Cow moo: freesoundslibrary.com (CC BY 4.0)
- Background UFO hum: Synthesized via Web Audio API

## Notes

- Anne prefers emoji cows (🐄 🐂) over CSS-animated cows
- No puns or funny messages - just clean gameplay
- Keep it a single file for easy sharing
