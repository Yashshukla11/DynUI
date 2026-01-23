# DynUI - Server-Driven UI

Server-Driven UI implementation with Flutter frontend and Node.js backend. Modify UI components via JSON configuration without app redeployment.

## SDUI vs. CMS

![SDUI vs CMS Comparison](https://res.cloudinary.com/dybbxzxlz/image/upload/v1769150445/sdui_jguth1.webp)

## Quick Start

### Backend
```bash
cd driver_backend
npm install
npm start
```
Server runs on `http://localhost:3000`

### Frontend
```bash
cd dynui_app
flutter pub get
flutter run
```

## API

**GET** `/uiConfig` - Returns UI configuration

```json
{
  "schemaVersion": "1.0",
  "components": {
    "type": "text|image",
    "value": "text content",
    "url": "image url"
  }
}
```

## Supported Components

- **Text**: `{"type": "text", "value": "content"}`
- **Image**: `{"type": "image", "url": "https://..."}`

## Network Configuration

- Android Emulator: `10.0.2.2:3000`
- iOS Simulator: `localhost:3000`
- Physical Device: Use computer's local IP

## Adding Components

1. Update JSON in `driver_backend/data/uiConfig.json`
2. Add model fields in `dynui_app/lib/model/ui_component.dart`
3. Add render logic in `dynui_app/lib/render/component_render.dart`
