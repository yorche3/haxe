# Efficient Sort — Haxe

Implementación de la especificación [08_Efficient_Sort](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) en **Haxe**, con un enfoque manual y minimalista.

**ES:** Implementa `quickSort`, `mergeSort`, `heapSort` y `redBlackTreeSort` sobre `Array<Int>` (con `Null<Array<Int>>` para distinguir entrada ausente) y un árbol LLRB 2-3 propio (`RedBlackTree` y `RedBlackNode`), sin delegar ordenamiento ni balanceo en bibliotecas. Se ejecuta con el intérprete Eval de Haxe (`--interp`) y el framework de pruebas **utest**.

**EN:** Implements `quickSort`, `mergeSort`, `heapSort`, and `redBlackTreeSort` over `Array<Int>` (using `Null<Array<Int>>` to distinguish absent input) and a custom LLRB 2-3 tree (`RedBlackTree` and `RedBlackNode`), without delegating sorting or balancing to libraries. It runs on the Haxe Eval interpreter (`--interp`) with the **utest** test framework.

---

## 📂 Archivos y estructura / Files & Structure

| Archivo / Directory | Propósito / Purpose |
|---|---|
| `src/EfficientSort.hx` | Implementación de los cuatro algoritmos y superficie de inspección / Implementation of the four algorithms and inspection surface |
| `src/RedBlackTree.hx` | Envoltorio opaco del árbol LLRB (`root` privado con `@:allow`) / Opaque LLRB tree wrapper (private `root` with `@:allow`) |
| `src/RedBlackNode.hx` | Nodo propio del árbol rojo-negro (`key`, `count`, `red`, `left`, `right`) / Own red-black node (`key`, `count`, `red`, `left`, `right`) |
| `test/EfficientSortTest.hx` | Suite utest (17 pruebas, 955 aserciones) / utest suite (17 tests, 955 assertions) |
| `RunTests.hx` | Punto de entrada de las pruebas / Test entry point |
| `build.hxml` | Configuración de compilación y ejecución / Build and run configuration |
| `.gitignore` | Artefactos ignorados / Ignored artifacts |

```text
haxe/core/algorithms/efficient_sort/
├── .gitignore
├── README.md
├── RunTests.hx
├── build.hxml
├── src/
│   ├── EfficientSort.hx
│   ├── RedBlackNode.hx
│   └── RedBlackTree.hx
└── test/
    └── EfficientSortTest.hx
```

**ES:** **Desviación de la ubicación esperada:** la especificación propone `src/efficient_sort.ext`, `test/efficient_sort_test.ext` y `test/run_tests.ext`. En Haxe cada tipo público vive en un fichero con el nombre de su clase en `PascalCase`, por lo que `src/` contiene `EfficientSort.hx`, `RedBlackTree.hx` y `RedBlackNode.hx`, `test/` contiene `EfficientSortTest.hx`, y el punto de entrada `RunTests.hx` vive en la raíz del módulo, igual que en `data_structures_basics` y `numbers`.

**EN:** **Deviation from the expected location:** the specification proposes `src/efficient_sort.ext`, `test/efficient_sort_test.ext`, and `test/run_tests.ext`. In Haxe each public type lives in a file named after its class in `PascalCase`, so `src/` holds `EfficientSort.hx`, `RedBlackTree.hx`, and `RedBlackNode.hx`, `test/` holds `EfficientSortTest.hx`, and the `RunTests.hx` entry point sits at the module root, as in `data_structures_basics` and `numbers`.

---

## 🛠️ Enfoque y construcción / Approach & Build

**ES:** El módulo se creó manualmente siguiendo la estructura de `data_structures_basics` y `numbers`. Los cuatro algoritmos y las rotaciones/recoloraciones del árbol LLRB se implementan manualmente sin usar `Array.sort` ni estructuras de árbol de biblioteca. `RedBlackNode` y `RedBlackTree` declaran sus campos privados y usan `@:allow(src.EfficientSort)` para mantener encapsulación frente a `test/`, exponiendo la superficie mínima de paso e inspección de solo lectura desde `EfficientSort`.

**EN:** The module was created manually following the structure of `data_structures_basics` and `numbers`. All four algorithms and the LLRB tree rotations/recolorings are implemented manually without `Array.sort` or library tree structures. `RedBlackNode` and `RedBlackTree` declare private fields with `@:allow(src.EfficientSort)` to preserve encapsulation from `test/`, exposing the minimal step and read-only inspection surface through `EfficientSort`.

Comando de inicialización realmente necesario / Initialization command actually required:

```bash
haxelib install utest
```

---

## 📄 Configuración clave / Key Configuration

`build.hxml`:

- `-main RunTests`: clase principal con `main()`.
- `-cp .`: raíz del módulo como ruta de clases; `src` y `test` se resuelven como paquetes (`package src;`, `package test;`).
- `--interp`: ejecución directa en el intérprete Eval de Haxe.
- `-lib utest`: librería de pruebas unitarias.
- `-w -WDeprecatedEnumAbstract`: suprime el aviso de sintaxis obsoleta interna de `utest`.

---

## 🚀 Compilación y ejecución / Build & Run

```bash
cd haxe/core/algorithms/efficient_sort
haxe build.hxml
```

**Salida real / Actual output:**

```text
utest/ui/text/PrintReport.hx:52: 
assertations: 955
successes: 955
errors: 0
failures: 0
warnings: 0
execution time: 0.003

results: ALL TESTS OK (success: true)
test.EfficientSortTest
  testAbsentInput: OK ................
  testAllEqual: OK ........................
  testAscending: OK ........................
  testHeapBuildEdges: OK .....
  testHeapInvariantsEvenSize: OK ......................
  testHeapInvariantsOddSize: OK ..................
  testNegatives: OK ........................
  testOddAndEvenSizes: OK ................................................
  testRepeatedNegatives: OK ........................
  testReverseOrdered: OK ........................
  testSequenceWithDuplicates: OK ........................
  testSiftDownGuardsAndValidCall: OK ........
  testSingleAndEmpty: OK ................................................
  testTreeAbsentSurface: OK ............
  testTreeReferenceCases: OK ..........................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
  testTwoElements: OK ........................................................................
  testUnorderedSequence: OK ........................
```

**ES:** La compilación (Haxe 4.3.7) no emite warnings ni errores; la línea `PrintReport.hx:52` es la traza propia de `utest`. Acta de evidencia: [`haxe.md`](../../../../docs/evidence/algorithms/efficient_sort/haxe.md).

**EN:** The build (Haxe 4.3.7) emits no warnings or errors; the `PrintReport.hx:52` line is `utest`'s own trace. Evidence record: [`haxe.md`](../../../../docs/evidence/algorithms/efficient_sort/haxe.md).

---

## 🧠 Algoritmos y operaciones / Algorithms & Operations

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `quickSort(arr)` | `Null<Array<Int>> → Null<Array<Int>>` | $O(n \log n)$ promedio / average, $O(n^2)$ peor / worst; pila / stack $O(\log n)$ | In-place, Hoare con pivote central; recurre en la partición menor e itera en la mayor / In-place, Hoare with middle pivot; recurses on smaller partition and loops on larger |
| `mergeSort(arr)` | `Null<Array<Int>> → Null<Array<Int>>` | $O(n \log n)$ todos los casos / all cases; espacio / space $O(n)$ | Top-down estable (`<=` prefiere izquierda); devuelve nuevo `Array<Int>` sin mutar entrada / Stable top-down (`<=` prefers left); returns new `Array<Int>` without mutating input |
| `heapSort(arr)` | `Null<Array<Int>> → Null<Array<Int>>` | $O(n \log n)$ peor / worst; espacio / space $O(1)$ auxiliar | In-place sobre max-heap plano (`Array<Int>`); construcción `O(n)` con `siftDown` iterativo / In-place over flat max-heap (`Array<Int>`); `O(n)` build with iterative `siftDown` |
| `redBlackTreeSort(arr)` | `Null<Array<Int>> → Null<Array<Int>>` | $O(n \log(d+1))$ inserción + $\Theta(n)$ emisión; espacio / space $O(d + n)$ | LLRB 2-3 con `count` por clave; devuelve nuevo `Array<Int>` sin mutar entrada / LLRB 2-3 with per-key `count`; returns new `Array<Int>` without mutating input |
| `heapBuild`, `siftDown` | `Null<Array<Int>> → Null<Array<Int>>` | $O(n)$ / $O(\log n)$ | Superficie de prueba para verificar invariantes de heap / Test surface for heap invariants |
| `rbEmpty`, `rbInsert`, `rbToSequence`, `rbRoot`, `rbKey`, `rbCount`, `rbIsRed`, `rbLeft`, `rbRight` | `RedBlackTree` / `RedBlackNode` → consulta o árbol | $O(1)$ inspectores, $O(\log d)$ inserción, $\Theta(n)$ emisión | Superficie de prueba de solo lectura para verificar invariantes LLRB desde `test/` / Read-only test surface to verify LLRB invariants from `test/` |

### Explicación teórica y ejemplos razonados / Theoretical explanation and worked examples

**1. `quickSort` (Hoare con pivote central / Hoare with middle pivot)**
- **Idea:** Elegir un pivote (`arr[low + ((high - low) >> 1)]`) y particionar el tramo `[low, high]` colocando valores `<= pivot` a la izquierda y `>= pivot` a la derecha, sin necesidad de una fase posterior de fusión.
- **Pasos e invariante:** `i` avanza desde `low` mientras `arr[i] < pivot` y `j` retrocede desde `high` mientras `arr[j] > pivot`. Si `i < j`, se intercambian y ambos índices avanzan (`i++`, `j--`), lo que evita ciclos infinitos con duplicados. Al cruzarse (`i >= j`), todo elemento en `[low, j]` es `<= pivot` y todo elemento en `[j + 1, high]` es `>= pivot`.
- **Terminación y coste:** Cada partición divide el rango en dos subproblemas estrictamente menores (`[lo, boundary]` y `[boundary + 1, hi]`). `quickSortHelper` recurre siempre sobre el subproblema menor e itera sobre el mayor (`while (lo < hi)`), acotando la profundidad de pila a $O(\log n)$ incluso en particiones desbalanceadas. El coste temporal es $O(n \log n)$ promedio y $O(n^2)$ en el peor caso.
- **Ejemplo razonado (`[3, 1, 2]`):** `lo = 0, hi = 2`, `mid = 1`, `pivot = 1`. `i = 0` (`3 >= 1` se detiene), `j = 2` (`2 > 1` baja a `j = 1`, `1 <= 1` se detiene). `swap(0, 1)` produce `[1, 3, 2]`, `i = 1, j = 0`. Se cumple `i >= j`, frontera `boundary = 0`. La parte izquierda `[0, 0]` es trivial; el bucle continúa con `lo = 1, hi = 2` (`[3, 2]`), particiona con `pivot = 3` y termina con `[1, 2, 3]`.

**2. `mergeSort` (Top-down estable / Stable top-down)**
- **Idea:** Dividir la secuencia en dos mitades hasta alcanzar casos base de tamaño 0 o 1 (trivialmente ordenados) y combinar dos mitades ya ordenadas en una nueva secuencia.
- **Pasos e invariante:** En `mergeTwo`, los índices `i` y `j` apuntan a las cabezas pendientes de `left` y `right`. Como ambas están ordenadas, `min(left[i], right[j])` es el menor elemento global pendiente. Usar `left[i] <= right[j]` prefiere la izquierda en empates, garantizando estabilidad.
- **Terminación y coste:** `values.slice` reduce el tamaño a la mitad en cada nivel ($\lceil \log_2 n \rceil$ niveles) hasta `values.length <= 1` (donde `values.copy()` devuelve una copia independiente). Cada nivel procesa $O(n)$ elementos, resultando en $O(n \log n)$ en todos los casos y $O(n)$ de memoria auxiliar viva.
- **Ejemplo razonado (`[4, 1, 3, 2]`):** Se divide en `[4, 1]` y `[3, 2]`, que se ordenan recursivamente a `[1, 4]` y `[2, 3]`. `mergeTwo` compara `1 <= 2` → `[1]`, `4 <= 2` falso → `[1, 2]`, `4 <= 3` falso → `[1, 2, 3]`, y vacía `left` → `[1, 2, 3, 4]` sin alterar el array original.

**3. `heapSort` (Max-heap plano / Flat max-heap)**
- **Idea:** Representar un árbol binario completo implícitamente en `Array<Int>` (hijos en `2i + 1` y `2i + 2`), manteniendo solo la propiedad de max-heap (`padre >= hijos`) para extraer el máximo en $O(\log n)$.
- **Pasos e invariante:** `heapBuild` aplica `siftDownImpl` desde el último padre `(n >> 1) - 1` hasta `0` en $O(n)$. Luego, en cada extracción `end` desde `n - 1` hasta `1`, se intercambia la raíz `arr[0]` con `arr[end]` y se restaura el prefijo `[0, end)` con `siftDownImpl(arr, end, 0)`. La invariante es: prefijo `[0, end)` es max-heap, sufijo `[end, n)` está ordenado y todo valor del prefijo es `<=` todo valor del sufijo.
- **Terminación y coste:** `siftDownImpl` desciende estrictamente hacia los hijos hasta una hoja o un padre ya válido; como el bucle de extracción decrece `end` en 1 hasta 0, el algoritmo termina en $O(n \log n)$ peor caso con $O(1)$ de memoria auxiliar.
- **Ejemplo razonado (`[2, 1, 3]`):** `heapBuild` comienza en `i = 0`, intercambia `2` con su hijo mayor `3` → `[3, 1, 2]`. Primera extracción (`end = 2`): intercambia `3` y `2` → `[2, 1 | 3]`, `siftDownImpl(arr, 2, 0)` mantiene `[2, 1 | 3]`. Segunda extracción (`end = 1`): intercambia `2` y `1` → `[1 | 2, 3]`.

**4. `redBlackTreeSort` (Árbol LLRB 2-3 con contador / Counted 2-3 LLRB tree)**
- **Idea:** Insertar cada entero en un árbol binario de búsqueda balanceado (Left-Leaning Red-Black 2-3) que acota la altura a $O(\log(d + 1))$ para $d$ claves distintas y agrupa duplicados en `count`.
- **Pasos e invariante:** Cada inserción busca la clave: si existe incrementa `count`; si no, crea un nodo rojo (`new RedBlackNode(value)`). Al regresar de la recursión, `repair` aplica en orden: (1) rotar izquierda si hay hijo derecho rojo e izquierdo negro, (2) rotar derecha si hay dos rojos izquierdos seguidos, (3) cambiar colores (`flipColors`) si ambos hijos son rojos. Finalmente `blacken` pinta la raíz de negro. Esto conserva la altura negra uniforme, ausencia de enlaces rojos derechos, ausencia de rojo-rojo y orden ABB.
- **Terminación y coste:** Cada inserción desciende por una altura acotada $O(\log(d + 1))$ y `inOrder` visita cada uno de los $d$ nodos una vez emitiendo `count` copias de cada clave en $\Theta(n)$ mediante `Array.push` ($O(1)$ amortizado). Total: $O(n \log(d + 1))$ peor caso y $O(d + n)$ espacio.
- **Ejemplo razonado (`[1, 2, 3]`):** Insertar `1` crea raíz negra `(1, count=1)`. Insertar `2` añade hijo derecho rojo `2`; `repair` rota a la izquierda y `blacken` deja raíz negra `2` con hijo izquierdo rojo `1`. Insertar `3` añade hijo derecho rojo `3`; `flipColors` cambia ambos hijos a negros y `blacken` deja raíz negra `2` con hijos negros `1` y `3`. `inOrder` emite `[1, 2, 3]`.

---

## 🧩 Decisiones de diseño / Design decisions

| Decisión / Decision | Alternativa considerada / Alternative | Razón / Reason |
|---|---|---|
| `RedBlackTree` y `RedBlackNode` con campos privados + `@:allow(src.EfficientSort)` e inspectores en `EfficientSort` / Private fields + `@:allow` and inspectors in `EfficientSort` | Campos `public` en `RedBlackNode` / `public` fields on `RedBlackNode` | Preserva la encapsulación del árbol frente a paquetes externos (`test/`) sin impedir que la suite verifique todas las invariantes directamente / Preserves tree encapsulation from external packages (`test/`) while letting the suite verify invariants directly |
| `Array<Int>` mutable y plano para todos los algoritmos / Mutable flat `Array<Int>` for all algorithms | Listas enlazadas o estructuras inmutables / Linked lists or immutable structures | Garantiza acceso e intercambio $O(1)$ en `quickSort` y `heapSort`, y `push` amortizado $O(1)$ en `mergeTwo` e `inOrder` / Guarantees $O(1)$ access and swap in `quickSort` and `heapSort`, and amortized $O(1)$ `push` in `mergeTwo` and `inOrder` |
| Uso de `Null<Array<Int>>` y `Null<RedBlackNode>` / Use of `Null<Array<Int>>` and `Null<RedBlackNode>` | Envoltorio `Option` o clase etiquetada / `Option` wrapper or tagged class | En Haxe `Array<Int>` es anulable de forma nativa (`Null<Array<Int>>`), lo que distingue `null` (`absent`) de `[]` sin envoltorios en Fase 1 / In Haxe `Array<Int>` is natively nullable (`Null<Array<Int>>`), distinguishing `null` (`absent`) from `[]` without wrappers in Phase 1 |

---

## 🔀 Adaptaciones idiomáticas / Idiomatic adaptations

| Especificación / Specification | Adaptación / Adaptation | Justificación / Justification |
|---|---|---|
| `quick_sort`, `merge_sort`, `heap_sort`, `red_black_tree_sort` | `camelCase`: `quickSort`, `mergeSort`, `heapSort`, `redBlackTreeSort` | Convención idiomática de nombres de métodos en Haxe / Idiomatic method naming convention in Haxe |
| `arr is absent return absent` | `Null<Array<Int>>` y `if (arr == null) return null;` | En Haxe (target Eval/estático), `Array<Int>` admite `null` vía `Null<T>`, distinguiendo ausencia de `[]` sin `Option` / In Haxe, `Array<Int>` supports `null` via `Null<T>`, distinguishing absence from `[]` without `Option` |
| `NIL` en el árbol LLRB | `Null<RedBlackNode>` (`null`) | `null` representa la hoja negra ausente; `isRed(null)` devuelve `false` sin leer campos / `null` represents the absent black leaf; `isRed(null)` returns `false` without reading fields |
| `div(a, 2)` | Desplazamiento aritmético `>> 1` (sobre longitudes/diferencias no negativas) / Arithmetic shift `>> 1` (on non-negative lengths/differences) | Equivalente entero exacto a `floor(a / 2)` para enteros no negativos en Haxe / Exact integer equivalent to `floor(a / 2)` for non-negative integers in Haxe |
| `sequence(size(left) + size(right), 0)` y asignación por índice | `new Array<Int>()` con `result.push(...)` | En Haxe `Array<Int>` es dinámico con `push` amortizado $O(1)$ y evita pre-rellenar con ceros / In Haxe `Array<Int>` is dynamic with amortized $O(1)$ `push`, avoiding zero pre-fill |
| Ubicación `src/efficient_sort.ext`, `test/run_tests.ext` | `src/EfficientSort.hx`, `src/RedBlackTree.hx`, `src/RedBlackNode.hx`, `test/EfficientSortTest.hx`, `RunTests.hx` | Haxe exige un fichero por clase pública en `PascalCase`; `RunTests.hx` en la raíz sigue las bases del lenguaje / Haxe requires one file per public class in `PascalCase`; root `RunTests.hx` follows language references |

---

## 🚨 Indicadores de fallo / Failure indicators

| Operación / Operation | Situación de fallo / Failure situation | Indicador / Indicator | Ejemplo / Example |
|---|---|---|---|
| `quickSort(arr)` | `arr` ausente (`null`) / absent `arr` (`null`) | `null` | `quickSort(null)` → `null` |
| `mergeSort(arr)` | `arr` ausente (`null`) / absent `arr` (`null`) | `null` | `mergeSort(null)` → `null` |
| `heapSort(arr)` | `arr` ausente (`null`) / absent `arr` (`null`) | `null` | `heapSort(null)` → `null` |
| `redBlackTreeSort(arr)` | `arr` ausente (`null`) / absent `arr` (`null`) | `null` | `redBlackTreeSort(null)` → `null` |
| `heapBuild(arr)` | `arr` ausente (`null`) / absent `arr` (`null`) | `null` | `heapBuild(null)` → `null` |
| `siftDown(arr, n, root)` | `arr == null` o rango inválido (`n <= 0 \|\| n > arr.length \|\| root < 0 \|\| root >= n`) | `null` (sin mutar / no mutation) | `siftDown([4, 2, 1, 3], 5, 0)` → `null` |
| `rbInsert`, `rbToSequence`, `rbRoot` | `tree == null` | `null` | `rbInsert(null, 5)` → `null` |

---

## ✅ Cobertura de pruebas / Test coverage

**ES:** Mapeo de suites: `quickSort` / `mergeSort` / `heapSort` / `redBlackTreeSort` → 11 casos de la especificación → grupo de ordenamiento y propiedad (`checkSort`, `testAbsentInput`) → `test/EfficientSortTest.hx` (`test.EfficientSortTest`) → `RunTests.hx` (`haxe build.hxml`). `heapBuild` / `siftDown` → invariantes de heap y guardas → `testHeapInvariantsEvenSize`, `testHeapInvariantsOddSize`, `testHeapBuildEdges`, `testSiftDownGuardsAndValidCall` → `test/EfficientSortTest.hx`. `rbEmpty` / `rbInsert` / `rbToSequence` / inspectores → invariantes LLRB tras cada inserción y casos ausentes → `testTreeReferenceCases`, `testTreeAbsentSurface` → `test/EfficientSortTest.hx`. Total: 17 métodos de prueba, 955 aserciones.

**EN:** Suite mapping: `quickSort` / `mergeSort` / `heapSort` / `redBlackTreeSort` → 11 specification cases → sorting & ownership group (`checkSort`, `testAbsentInput`) → `test/EfficientSortTest.hx` (`test.EfficientSortTest`) → `RunTests.hx` (`haxe build.hxml`). `heapBuild` / `siftDown` → heap invariants & guards → `testHeapInvariantsEvenSize`, `testHeapInvariantsOddSize`, `testHeapBuildEdges`, `testSiftDownGuardsAndValidCall` → `test/EfficientSortTest.hx`. `rbEmpty` / `rbInsert` / `rbToSequence` / inspectors → LLRB invariants after each insert & absent surface → `testTreeReferenceCases`, `testTreeAbsentSurface` → `test/EfficientSortTest.hx`. Total: 17 test methods, 955 assertions.

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Secuencia desordenada / Unordered sequence (`[12, 11, 13, 5, 6, 7]`) | Sí | `testUnorderedSequence` (`test/EfficientSortTest.hx:55`) | Verifica los 4 algoritmos, frecuencias y propiedad / Checks all 4 algorithms, frequencies, ownership |
| Secuencia con duplicados / Sequence with duplicates (`[4, 10, 3, 5, 1, 4]`) | Sí | `testSequenceWithDuplicates` (`:59`) | Cubre los 4 algoritmos / Covers all 4 algorithms |
| Todos iguales / All equal (`[5, 5, 5]`) | Sí | `testAllEqual` (`:63`) | Cubre los 4 algoritmos / Covers all 4 algorithms |
| Ascendente / Ascending (`[1, 2, 3, 4, 5]`) | Sí | `testAscending` (`:67`) | Cubre los 4 algoritmos / Covers all 4 algorithms |
| Secuencia ordenada inversamente / Reverse-ordered (`[9, 8, 7, 6, 5, 4]`) | Sí | `testReverseOrdered` (`:71`) | Cubre los 4 algoritmos / Covers all 4 algorithms |
| Tamaño impar y par / Odd and even sizes (`[3, 1, 2]`, `[4, 2, 1, 3]`) | Sí | `testOddAndEvenSizes` (`:75`) | Cubre los 4 algoritmos / Covers all 4 algorithms |
| Negativos / Negatives (`[0, -5, 7, -2, 3]`) | Sí | `testNegatives` (`:80`) | Cubre los 4 algoritmos / Covers all 4 algorithms |
| Dos elementos / Two elements (`[2, 1]`, `[1, 2]`, `[1, 1]`) | Sí | `testTwoElements` (`:84`) | Cubre los 4 algoritmos / Covers all 4 algorithms |
| Negativos repetidos / Repeated negatives (`[-1, 0, -1]`) | Sí | `testRepeatedNegatives` (`:90`) | Cubre los 4 algoritmos / Covers all 4 algorithms |
| Un solo elemento y vacía / Single and empty (`[1]`, `[]`) | Sí | `testSingleAndEmpty` (`:94`) | Verifica identidad in-place y copia nueva en `mergeSort` / `redBlackTreeSort` / Checks in-place identity and new copy in `mergeSort` / `redBlackTreeSort` |
| Entrada ausente / Absent input (`null`) | Sí | `testAbsentInput` (`:99`) | Distingue `null` de `[]`, `[0]` y `[-1]` en los 4 algoritmos / Distinguishes `null` from `[]`, `[0]`, `[-1]` across all 4 |
| Invariantes de heap (pares, impares, bordes y guardas) / Heap invariants (even, odd, edges, guards) | Sí | `testHeapInvariantsEvenSize`, `testHeapInvariantsOddSize`, `testHeapBuildEdges`, `testSiftDownGuardsAndValidCall` (`:135–176`) | Comprueba `padre >= hijos`, sufijo ordenado, `prefijo <= sufijo` y llamadas inválidas a `siftDown` / Verifies `parent >= children`, sorted suffix, `prefix <= suffix`, and invalid `siftDown` calls |
| Invariantes LLRB tras cada inserción y superficie ausente / LLRB invariants after each insert & absent surface | Sí | `testTreeReferenceCases`, `testTreeAbsentSurface` (`:218–242`) | Comprueba orden ABB, raíz negra, sin rojo-rojo, sin enlace rojo derecho, altura negra igual y suma de `count` / Checks BST order, black root, no red-red, no right red link, equal black height, `count` sum |

---

## ⚠️ Limitaciones conocidas / Known limitations

| Limitación / Limitation | Impacto / Impact | Alternativa o plan / Workaround or plan |
|---|---|---|
| `quickSort` con pivote central determinista admite peor caso $O(n^2)$ / Deterministic middle-pivot `quickSort` admits $O(n^2)$ worst case | Ciertas secuencias adversas degradan el tiempo de ejecución aunque la pila siga acotada a $O(\log n)$ / Certain adversarial inputs degrade runtime while stack stays $O(\log n)$ | Inherente a la estrategia especificada; mediana de tres o pivote aleatorio quedan como variantes teóricas / Inherent to the specified strategy; median-of-three or random pivot remain theoretical alternatives |
| Haxe no garantiza TCO uniforme en todos los targets / Haxe does not guarantee uniform TCO across all targets | Las llamadas recursivas en `mergeSortCopy`, `insertNode` e `inOrder` consumen pila $O(\log n)$ / Recursive calls in `mergeSortCopy`, `insertNode`, and `inOrder` use $O(\log n)$ stack | La altura LLRB $O(\log d)$ y la partición por mitades de `mergeSort` mantienen la profundidad acotada logarítmicamente / LLRB height $O(\log d)$ and `mergeSort` halving keep stack depth logarithmically bounded |

---

## 📝 Notas de implementación / Implementation Notes

**ES:** Haxe no garantiza TCO de forma uniforme en todos los objetivos de compilación; en este módulo la recursión está acotada logarítmicamente en `quickSortHelper` (recursión solo sobre la partición menor + bucle `while` sobre la mayor), `mergeSortCopy` (división a la mitad) e `insertNode` / `inOrder` (altura LLRB $O(\log d)$). `siftDownImpl` es completamente iterativo.

En propiedad y memoria, `quickSort` y `heapSort` mutan el `Array<Int>` in-place y devuelven la misma referencia (`work == result`), mientras `mergeSort` y `redBlackTreeSort` devuelven siempre un nuevo `Array<Int>` (`work != result`), incluso para `[]` y `[1]`. Las pruebas en `test/EfficientSortTest.hx` viven en el paquete `test`, distinto de `src`, y acceden al árbol mediante la superficie mínima de inspección expuesta por `EfficientSort` (Vía B de la especificación; el comentario en `src/EfficientSort.hx` menciona Vía A, aunque `@:allow(src.EfficientSort)` encapsula efectivamente los nodos).

**EN:** Haxe does not guarantee uniform TCO across compilation targets; in this module recursion depth is logarithmically bounded in `quickSortHelper` (recurse only on smaller partition + `while` loop on larger), `mergeSortCopy` (halving), and `insertNode` / `inOrder` (LLRB height $O(\log d)$). `siftDownImpl` is strictly iterative.

Regarding ownership and memory, `quickSort` and `heapSort` mutate `Array<Int>` in-place and return the same reference (`work == result`), whereas `mergeSort` and `redBlackTreeSort` always return a new `Array<Int>` (`work != result`), even for `[]` and `[1]`. Tests in `test/EfficientSortTest.hx` live in the `test` package, separate from `src`, and inspect the tree through the minimal inspection surface exposed by `EfficientSort` (specification Path B; the doc comment in `src/EfficientSort.hx` mentions Path A, though `@:allow(src.EfficientSort)` effectively encapsulates the nodes).

**ES:** Este proyecto también está implementado en otros lenguajes. Explora el repositorio principal para consultar las demás versiones.

**EN:** This project is also implemented in other languages. Explore the main repository to see the other versions.

---

## 🔍 Checklist de validación / Validation checklist

- [x] **ES:** La suite nativa se ejecutó y su salida real está copiada en este README. / **EN:** The native suite ran and its real output is copied in this README.
- [x] **ES:** _Algoritmos y operaciones_ incluye explicación teórica (idea, invariantes, terminación, coste) y ejemplo razonado cuando el módulo pertenece a Core. / **EN:** _Algorithms & Operations_ includes theoretical explanation (idea, invariants, termination, cost) and a worked example for Core modules.
- [x] **ES:** No hay rutas absolutas del autor, credenciales ni salidas inventadas. / **EN:** No author absolute paths, credentials, or invented outputs.
- [x] **ES:** Los enlaces relativos resuelven dentro del repositorio y el documento es bilingüe. / **EN:** Relative links resolve inside the repository and the document is bilingual.
- [x] **ES:** Ninguna sección repite en bloque lo que ya dice la especificación. / **EN:** No section copies the specification verbatim.

---

## 📚 Referencias / References

| Tipo / Kind | Referencia / Reference |
|---|---|
| Especificación / Specification | [`08_Efficient_Sort.md`](../../../../docs/core/algorithms/08_Efficient_Sort.md) |
| Guía por familias / Family guide | [`08_Efficient_Sort.md`](../../../../docs/implementations/08_Efficient_Sort.md) |
| Primera base del lenguaje / First language reference | `data_structures_basics` — [`haxe/core/algorithms/data_structures_basics/`](../data_structures_basics/) |
| Segunda base del lenguaje / Second language reference | `numbers` — [`haxe/core/foundations/numbers/`](../../foundations/numbers/) |
| Guía de inicialización / Initialisation guide | [`core/00_Project_Initialization_Guide.md`](../../../../docs/core/00_Project_Initialization_Guide.md) |
| Adaptaciones idiomáticas / Idiomatic adaptations | [`AGENT_Template.md`](../../../../docs/AGENT_Template.md) |
| Validación de la documentación / Documentation validation | [`WORKFLOW.md`](../../../../docs/WORKFLOW.md) |
| Documentación oficial del lenguaje / Language official docs | [Haxe Manual](https://haxe.org/manual/) |

---

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*
