# Bakery asset usage

These starter graphics are AI-generated design references, not verified photographs of the bakery's actual products or stock. Product screens label the artwork as illustrative and direct customers to confirm product designs and availability.

| Filename | Folder / role | Activated location |
|---|---|---|
| `faith_jj_logo.png` | `logo/`, full brand logo | Splash fallback, home header, About, Contact, and reusable brand mark. Uses `BoxFit.contain` to preserve the full logo. |
| `home_banner.png` | `banners/`, promotional artwork | Home hero, complete image is a Shop Now tap target; its embedded lettering is not duplicated. |
| `splash_screen_concept.png` | `banners/`, splash artwork | Animated Flutter splash, `BoxFit.contain`. |
| `birthday_cakes.jpg` | `categories/`, birthday cake category | Home category tile, `BoxFit.cover` in the category tile only. |
| `bread.jpg` | `categories/`, bread category | Home category tile. |
| `cookies.jpg` | `categories/`, cookies category | Home category tile and illustrative placeholder for cookies (there is no cookie product photo). |
| `cupcakes.jpg` | `categories/`, cupcakes category | Home category tile. |
| `doughnuts.jpg` | `categories/`, doughnut category | Home category tile. |
| `pastries.jpg` | `categories/`, pastry category | Home category tile. |
| `special_cakes.jpg` | `categories/`, special cake category | Home category tile. |
| `chocolate_cupcakes.jpg` | `products/`, cupcake artwork | Chocolate cupcake product card and details. |
| `chocolate_drip_cake.jpg` | `products/`, cake artwork | Wedding cake product and wedding category illustration. |
| `fresh_bread.jpg` | `products/`, loaf artwork | Bread product card and details. |
| `pink_cupcake.jpg` | `products/`, cupcake artwork | Cupcake product card and details. |
| `pink_doughnuts.jpg` | `products/`, doughnut artwork | Doughnut product card and details. |
| `pink_rose_cake.jpg` | `products/`, decorated cake artwork | Special and custom cake product illustrations. |
| `sausage_pastries.jpg` | `products/`, pastry artwork | Generic pastry, meat pie, and chicken pie illustrations. It does not verify pie filling or the bakery's final product. |
| `strawberry_chocolate_cake.jpg` | `products/`, cake artwork | Birthday cake illustration. |
| `app_icon_concept.png` | `android/`, legacy launcher icon concept | Copied unchanged to `android/app/src/main/res/drawable-nodpi/app_icon_concept.png` and set as the legacy Android launcher icon. |
| `launcher_background.png` | `android/`, adaptive icon background | Copied unchanged to Android `drawable-nodpi` and used by both adaptive launcher icon XML files. |
| `ic_launcher_foreground.xml` | Android vector artwork based on the brand mark | Adaptive launcher foreground, centered in the Android safe zone. The supplied foreground concept includes a full wordmark on a white tile and is not used as a masked foreground. |
| `icons/clean/home.png` | Cropped supplied home navigation tile | Bottom navigation Home. |
| `icons/clean/categories.png` | Cropped supplied categories tile | Bottom navigation Categories. |
| `icons/clean/cart.png` | Cropped supplied cart tile | Bottom navigation Cart and empty-cart illustration. |
| `icons/clean/contact.png` | Cropped supplied contact tile | Bottom navigation Contact. |
| `icons/clean/about.png` | Cropped supplied About tile | Home shortcut to business information. |
| `icons/clean/privacy.png` | Cropped supplied privacy tile | Privacy policy entry. |
| `icons/clean/whatsapp.png` | Cropped supplied WhatsApp tile | Home shortcut, checkout actions and WhatsApp contact action. |
| `icons/clean/call.png` | Cropped supplied call tile | Contact call action. |
| `icons/clean/location.png` | Cropped supplied location tile | Home address card and Contact address. |
| `icons/clean/back.png` | Cropped supplied back tile | Detail, checkout, About, Privacy and business-information app bars. |

The original 256×256 icon tiles have their generated filename captions cropped from the bottom to create the 256×208 images in `icons/clean/`. The originals remain in place. `menu.png` and `offers.png` are not shown because the app has no extra menu screen or verified offers. `source_asset_board.png` remains an audit/reference collage and is never loaded as a product image.
