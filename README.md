# SwiftUI Project Setup

This project requires setup before building. Follow these steps:

## Required Setup

### 1. Configure Signing
1. Open project in Xcode
2. Select project → target → **Signing & Capabilities**
3. Select your **Team** (requires Apple Developer account for device testing)
4. Bundle ID is already set - no changes needed

### 2. Set Up iCloud Container
This project uses iCloud for data syncing:

1. **Create container** at [Apple Developer Portal](https://developer.apple.com):
   - Go to Identifiers → iCloud Containers → **+**
   - Use ID like `iCloud.com.yourname.projectname`

2. **Update Xcode**:
   - In **Signing & Capabilities** → **iCloud** section
   - Uncheck existing container
   - Add your new container

### 3. Build & Test
- **Simulator**: Works after signing setup
- **Device**: Requires paid developer account
- **iCloud sync**: Sign into same iCloud account on test devices
