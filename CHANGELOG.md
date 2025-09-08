# 0.1.0 - May 2023

- Initial release.

# 0.1.1 - June 2023

- Version locked js to 0.6.5

# 0.1.2 - July 2023

- Reverted js version lock
- Fixed path issue with BrazeWebPlugin

# 0.1.3 - August 2023

- Fixed `BrazeClient.logCustumEvent` to properly convert dart Maps to js Objects
- Improved Documentation

# 0.1.4 - August 2023

- Improved Documentation

# 0.2.0 - September 2025

### Breaking Changes

- **Migrated to `dart:js_interop`**: Replaced the deprecated `js` package with the modern `dart:js_interop` API for JavaScript interop
- **Minimum SDK requirements updated**:
  - Dart SDK: >=3.3.0 <4.0.0 (was >=2.17.6 <4.0.0)
  - Flutter: >=3.0.0 (was >=2.0.0)
- **Updated Braze Web SDK to v6.1**: The recommended Braze Web SDK version in documentation has been updated from 4.7 to 6.1

### New Features

- **Exported `InitializationOptions`**: Now directly accessible from the main library for better developer experience

### Internal Changes

- Removed dependency on deprecated `js` package
