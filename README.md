# Almee3Kit

الكود المشترك بين تطبيقات عبدالله اللميع ([almee3.com](https://almee3.com)).

| الجزء | الاستعمال |
|---|---|
| الألوان الموحّدة (كحلي وذهبي) | `Almee3Theme.gold`، `Almee3Theme.background`، `.almee3Screen()` |
| صفحة «عن المطوّر» بالعربي والإنجليزي | `Almee3DeveloperView()` أو `Almee3DeveloperView(titleFont: { .custom("Farah", size: $0) })` |
| بطاقة المشاركة | `Almee3ShareFooter()` و`.almee3ShareFrame()` |

## الإضافة إلى تطبيق
- XcodeGen (`project.yml`):
  ```yaml
  packages:
    Almee3Kit:
      url: https://github.com/allmee3/almee3-kit
      revision: <commit>
  targets:
    App:
      dependencies:
        - package: Almee3Kit
  ```
- ثم في الكود: `import Almee3Kit`.

كل تطبيق مثبّت على commit محدد، فلا يتغيّر تطبيق حتى يُرفع رقمه فيه.

## اللغة
تتبع لغة الجهاز: عربي أو إنجليزي. التطبيق نفسه يجب أن يعلن دعم الإنجليزية (`knownRegions` / `CFBundleLocalizations`).
