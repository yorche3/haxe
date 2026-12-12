package src;

/**
 * Módulo 08: ordenación eficiente (quick, merge, heap y árbol rojo-negro).
 *
 * Contrato: `null` es la secuencia ausente y el array vacío la presente vacía, de modo que se
 * distinguen. Quick y heap ordenan in-place y devuelven el mismo array; merge y rojo-negro
 * devuelven un array nuevo, también para cero o un elemento, sin modificar la entrada.
 *
 * Costes reales: quick usa Hoare con pivote central y recurre solo sobre la partición menor (pila
 * O(log n) aunque la partición se desbalancee; O(n log n) promedio, O(n²) peor). Merge es
 * top-down estable sobre copias y usa O(n) por nivel. Heap opera sobre un `Array<Int>` mutable con
 * acceso e intercambio O(1): construir cuesta O(n), cada descenso O(log n) y ordenar O(n log n)
 * con O(1) auxiliar. El árbol LLRB muta en el sitio, con contador por clave, y emite en Θ(n).
 *
 * Superficie de prueba (Vía A, mismo paquete que `test/` aunque las clases son privadas y
 * `@:allow` las abre a esta clase): `heapBuild`, `siftDown`, `rbEmpty`, `rbInsert`,
 * `rbToSequence`, `rbRoot` y los inspectores del nodo. Las invariantes las comprueba la suite;
 * no hay un `isValid` opaco. Una llamada inválida devuelve `null` (ausente).
 */
class EfficientSort {

    // -----------------------------------------------------------------------
    // Utilidades
    // -----------------------------------------------------------------------

    static function swap(arr:Array<Int>, i:Int, j:Int):Void {
        var temp = arr[i];
        arr[i] = arr[j];
        arr[j] = temp;
    }

    // -----------------------------------------------------------------------
    // Quick sort: Hoare con pivote central
    // -----------------------------------------------------------------------

    /**
     * Devuelve la frontera `j` con `low <= j < high`; el pivote es el valor del índice central y
     * no cambia durante la partición. Las guardas `i < high` y `j > low` evitan salir del rango.
     */
    static function partition(arr:Array<Int>, low:Int, high:Int):Int {
        var pivot = arr[low + ((high - low) >> 1)];
        var i = low;
        var j = high;
        while (true) {
            while (i < high && arr[i] < pivot) i++;
            while (j > low && arr[j] > pivot) j--;
            if (i >= j) return j;
            swap(arr, i, j);
            i++;
            j--;
        }
    }

    /** Recurre sobre la partición menor e itera sobre la mayor: pila O(log n). */
    static function quickSortHelper(arr:Array<Int>, low:Int, high:Int):Void {
        var lo = low;
        var hi = high;
        while (lo < hi) {
            var boundary = partition(arr, lo, hi);
            if (boundary - lo < hi - boundary) {
                quickSortHelper(arr, lo, boundary);
                lo = boundary + 1;
            } else {
                quickSortHelper(arr, boundary + 1, hi);
                hi = boundary;
            }
        }
    }

    public static function quickSort(arr:Null<Array<Int>>):Null<Array<Int>> {
        if (arr == null) return null;
        if (arr.length > 1) quickSortHelper(arr, 0, arr.length - 1);
        return arr;
    }

    // -----------------------------------------------------------------------
    // Merge sort: top-down y estable sobre copias
    // -----------------------------------------------------------------------

    /** Fusiona dos tramos ordenados prefiriendo la izquierda en los empates (estable). */
    static function mergeTwo(left:Array<Int>, right:Array<Int>):Array<Int> {
        var result = new Array<Int>();
        var i = 0;
        var j = 0;
        while (i < left.length && j < right.length) {
            if (left[i] <= right[j]) {
                result.push(left[i]);
                i++;
            } else {
                result.push(right[j]);
                j++;
            }
        }
        while (i < left.length) {
            result.push(left[i]);
            i++;
        }
        while (j < right.length) {
            result.push(right[j]);
            j++;
        }
        return result;
    }

    static function mergeSortCopy(values:Array<Int>):Array<Int> {
        if (values.length <= 1) return values.copy();
        var mid = values.length >> 1;
        var left = mergeSortCopy(values.slice(0, mid));
        var right = mergeSortCopy(values.slice(mid, values.length));
        return mergeTwo(left, right);
    }

    public static function mergeSort(arr:Null<Array<Int>>):Null<Array<Int>> {
        if (arr == null) return null;
        return mergeSortCopy(arr);
    }

    // -----------------------------------------------------------------------
    // Heap sort: max-heap plano sobre un array mutable
    // -----------------------------------------------------------------------

    /** Desciende mientras `root` no sea hoja. Precondición interna: `0 <= root < n <= length`. */
    static function siftDownImpl(arr:Array<Int>, n:Int, root:Int):Void {
        var current = root;
        while (true) {
            var largest = current;
            var left = 2 * current + 1;
            var right = left + 1;
            if (left < n && arr[left] > arr[largest]) largest = left;
            if (right < n && arr[right] > arr[largest]) largest = right;
            if (largest == current) return;
            swap(arr, current, largest);
            current = largest;
        }
    }

    public static function heapSort(arr:Null<Array<Int>>):Null<Array<Int>> {
        if (arr == null) return null;
        var n = arr.length;
        if (n > 1) {
            heapBuild(arr);
            var end = n - 1;
            while (end > 0) {
                swap(arr, 0, end);
                siftDownImpl(arr, end, 0);
                end--;
            }
        }
        return arr;
    }

    /** Construcción bottom-up del max-heap: O(n). */
    public static function heapBuild(arr:Null<Array<Int>>):Null<Array<Int>> {
        if (arr == null) return null;
        var n = arr.length;
        var i = (n >> 1) - 1;
        while (i >= 0) {
            siftDownImpl(arr, n, i);
            i--;
        }
        return arr;
    }

    /**
     * Repara el heap desde `root` dentro de las primeras `n` posiciones. Exige
     * `0 <= root < n <= arr.length` y devuelve `null` sin tocar la secuencia si la llamada es
     * inválida.
     */
    public static function siftDown(arr:Null<Array<Int>>, n:Int, root:Int):Null<Array<Int>> {
        if (arr == null) return null;
        if (n <= 0 || n > arr.length || root < 0 || root >= n) return null;
        siftDownImpl(arr, n, root);
        return arr;
    }

    // -----------------------------------------------------------------------
    // Árbol rojo-negro LLRB 2-3
    // -----------------------------------------------------------------------

    static function isRed(node:Null<RedBlackNode>):Bool {
        return node != null && node.red;
    }

    static function leftLeftRed(node:RedBlackNode):Bool {
        var left = node.left;
        return left != null && isRed(left.left);
    }

    /** El hijo hereda el color del enlace y el nodo pasa a rojo: `count` viaja con su clave. */
    static function rotateLeft(node:RedBlackNode):RedBlackNode {
        var child = node.right;
        if (child == null) return node;
        node.right = child.left;
        child.left = node;
        child.red = node.red;
        node.red = true;
        return child;
    }

    static function rotateRight(node:RedBlackNode):RedBlackNode {
        var child = node.left;
        if (child == null) return node;
        node.left = child.right;
        child.right = node;
        child.red = node.red;
        node.red = true;
        return child;
    }

    /** Presupone ambos hijos presentes y rojos, garantizado por la inserción. */
    static function flipColors(node:RedBlackNode):RedBlackNode {
        node.red = !node.red;
        var left = node.left;
        var right = node.right;
        if (left != null) left.red = !left.red;
        if (right != null) right.red = !right.red;
        return node;
    }

    /** Las tres reglas en orden: una rotación puede exponer la siguiente. */
    static function repair(node:RedBlackNode):RedBlackNode {
        var current = node;
        if (isRed(current.right) && !isRed(current.left)) current = rotateLeft(current);
        if (isRed(current.left) && leftLeftRed(current)) current = rotateRight(current);
        if (isRed(current.left) && isRed(current.right)) current = flipColors(current);
        return current;
    }

    /** Un duplicado solo incrementa el contador del nodo. */
    static function insertNode(node:Null<RedBlackNode>, value:Int):RedBlackNode {
        if (node == null) return new RedBlackNode(value);
        if (value < node.key) {
            node.left = insertNode(node.left, value);
        } else if (value > node.key) {
            node.right = insertNode(node.right, value);
        } else {
            node.count = node.count + 1;
        }
        return repair(node);
    }

    static function blacken(node:Null<RedBlackNode>):Null<RedBlackNode> {
        if (node != null) node.red = false;
        return node;
    }

    static function inOrder(node:Null<RedBlackNode>, result:Array<Int>):Void {
        if (node == null) return;
        inOrder(node.left, result);
        var count = node.count;
        while (count > 0) {
            result.push(node.key);
            count--;
        }
        inOrder(node.right, result);
    }

    public static function redBlackTreeSort(arr:Null<Array<Int>>):Null<Array<Int>> {
        if (arr == null) return null;
        var tree:Null<RedBlackTree> = rbEmpty();
        for (value in arr) {
            tree = rbInsert(tree, value);
        }
        return rbToSequence(tree);
    }

    public static function rbEmpty():Null<RedBlackTree> {
        return new RedBlackTree();
    }

    /** Inserción completa: repara el camino recorrido y pinta la raíz de negro. */
    public static function rbInsert(tree:Null<RedBlackTree>, value:Int):Null<RedBlackTree> {
        if (tree == null) return null;
        tree.root = blacken(insertNode(tree.root, value));
        return tree;
    }

    public static function rbToSequence(tree:Null<RedBlackTree>):Null<Array<Int>> {
        if (tree == null) return null;
        var result = new Array<Int>();
        inOrder(tree.root, result);
        return result;
    }

    public static function rbRoot(tree:Null<RedBlackTree>):Null<RedBlackNode> {
        return tree == null ? null : tree.root;
    }

    public static function rbKey(node:RedBlackNode):Int {
        return node.key;
    }

    public static function rbCount(node:RedBlackNode):Int {
        return node.count;
    }

    public static function rbIsRed(node:RedBlackNode):Bool {
        return node.red;
    }

    public static function rbLeft(node:RedBlackNode):Null<RedBlackNode> {
        return node.left;
    }

    public static function rbRight(node:RedBlackNode):Null<RedBlackNode> {
        return node.right;
    }
}
