# libkdtree++ для AltLinux (p11)

Клон gear-репозитория ALT, ветка `afalina`: пакет Сизифа 0.7.5, пересобранный
для p11. Зеркало на GitHub: `antioff/libkdtreepp` («+» в имени GitHub не
принимает). Обычное имя пакета, обновляет системный через `apt-get dist-upgrade`.

## Описание программы

### Что это и для чего

Библиотека C++ из одних заголовков: дерево для быстрого поиска ближайших точек
в пространстве. Нужна только при сборке программ, в p11 её использует один
пакет: `freecad`.

### Установка

От root:

```bash
apt-get install libkdtree++-devel
```

### Настройка

Не нужна.

### Как пользоваться

`#include <kdtree++/kdtree.hpp>`, ключи компилятора: `pkg-config --cflags libkdtree++`.
Примеры кода в пакете `libkdtree++-examples`.

### Примеры

```bash
rpm -ql libkdtree++-examples
```

### Быстрые команды

```bash
rpm -q libkdtree++-devel
```

### Что проверено

25.12.2026: пример с поиском ближайшей точки собирается GCC 13 в режимах C++20 и
C++23 и работает. Тесты upstream идут в `%check`.

## Почему не версия из p11

В p11 0.7.0, в режиме C++23 не компилируется: `allocator_type has no member
named 'destroy'`. Запись в общем списке: `../SYSTEM-LIBS.md`.

## Сборка и обновление

```bash
~/aflinux/git/RPM/build-gear.sh libkdtree++
./update-sources.sh -c
```

Вручную: `git fetch alt --tags`, слить новый тег ALT в `afalina`, в spec Release
`<релиз ALT>.afalina1` и запись в `%changelog`, `gear-commit`,
`gear-create-tag`, `../build-gear.sh libkdtree++`.
