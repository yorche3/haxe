package test;

import utest.Assert;
import utest.ITest;
import src.EfficientSort;
import src.RedBlackNode;
import src.RedBlackTree;

/**
 * Unit tests for EfficientSort (spec 08_Efficient_Sort.md, Test Cases table: 11 rows).
 * Absent input is represented natively with Null<Array<Int>>.
 */
class EfficientSortTest implements ITest {
    static final names:Array<String> = ["quickSort", "mergeSort", "heapSort", "redBlackTreeSort"];
    static final inPlace:Array<Bool> = [true, false, true, false];

    public function new() {}

    static function algorithms():Array<Null<Array<Int>> -> Null<Array<Int>>> {
        return [
            EfficientSort.quickSort,
            EfficientSort.mergeSort,
            EfficientSort.heapSort,
            EfficientSort.redBlackTreeSort
        ];
    }

    static function frequencies(a:Array<Int>):Map<Int, Int> {
        var m = new Map<Int, Int>();
        for (x in a) m.set(x, (m.exists(x) ? m.get(x) : 0) + 1);
        return m;
    }

    static function sameFrequencies(a:Array<Int>, b:Array<Int>):Bool {
        var fa = frequencies(a);
        var fb = frequencies(b);
        for (k in fa.keys()) if (fb.get(k) != fa.get(k)) return false;
        for (k in fb.keys()) if (!fa.exists(k)) return false;
        return true;
    }

    // Runs every algorithm on an isolated copy and checks content, length, frequencies and ownership.
    function checkSort(caseName:String, standardInput:Array<Int>, standardOutput:Array<Int>):Void {
        var fns = algorithms();
        for (i in 0...fns.length) {
            var label = names[i] + " / " + caseName;
            var work = standardInput.copy();
            var result = fns[i](work);
            Assert.notNull(result, label + ": result should be present");
            if (result == null) continue;
            Assert.same(standardOutput, result, label + ": output should be " + standardOutput);
            Assert.equals(standardInput.length, result.length, label + ": length should be preserved");
            Assert.isTrue(sameFrequencies(standardInput, result), label + ": frequencies should be preserved");
            if (inPlace[i]) {
                Assert.isTrue(work == result, label + ": should keep input identity (in-place)");
                Assert.same(standardOutput, work, label + ": input container should contain the output");
            } else {
                Assert.isTrue(work != result, label + ": should return a different container");
                Assert.same(standardInput, work, label + ": input should not be altered");
            }
        }
    }

    // ===== Sorting and ownership: one test per table row =====

    public function testUnorderedSequence():Void {
        checkSort("unordered", [12, 11, 13, 5, 6, 7], [5, 6, 7, 11, 12, 13]);
    }

    public function testSequenceWithDuplicates():Void {
        checkSort("duplicates", [4, 10, 3, 5, 1, 4], [1, 3, 4, 4, 5, 10]);
    }

    public function testAllEqual():Void {
        checkSort("all equal", [5, 5, 5], [5, 5, 5]);
    }

    public function testAscending():Void {
        checkSort("ascending", [1, 2, 3, 4, 5], [1, 2, 3, 4, 5]);
    }

    public function testReverseOrdered():Void {
        checkSort("reverse", [9, 8, 7, 6, 5, 4], [4, 5, 6, 7, 8, 9]);
    }

    public function testOddAndEvenSizes():Void {
        checkSort("odd size", [3, 1, 2], [1, 2, 3]);
        checkSort("even size", [4, 2, 1, 3], [1, 2, 3, 4]);
    }

    public function testNegatives():Void {
        checkSort("negatives", [0, -5, 7, -2, 3], [-5, -2, 0, 3, 7]);
    }

    public function testTwoElements():Void {
        checkSort("two elements [2, 1]", [2, 1], [1, 2]);
        checkSort("two elements [1, 2]", [1, 2], [1, 2]);
        checkSort("two elements [1, 1]", [1, 1], [1, 1]);
    }

    public function testRepeatedNegatives():Void {
        checkSort("repeated negatives", [-1, 0, -1], [-1, -1, 0]);
    }

    public function testSingleAndEmpty():Void {
        checkSort("single element", [1], [1]);
        checkSort("empty", [], []);
    }

    public function testAbsentInput():Void {
        var fns = algorithms();
        for (i in 0...fns.length) {
            Assert.isNull(fns[i](null), names[i] + " / absent: should return absent");
            Assert.notNull(fns[i]([]), names[i] + " / absent: present empty should not be absent");
            Assert.same([0], fns[i]([0]), names[i] + " / absent: [0] should stay [0]");
            Assert.same([-1], fns[i]([-1]), names[i] + " / absent: [-1] should stay [-1]");
        }
    }

    // ===== Heap =====

    static function heapProperty(a:Array<Int>, n:Int):Bool {
        for (i in 0...n) {
            var l = 2 * i + 1;
            var r = l + 1;
            if (l < n && a[i] < a[l]) return false;
            if (r < n && a[i] < a[r]) return false;
        }
        return true;
    }

    function checkHeap(label:String, standardInput:Array<Int>):Void {
        var a = standardInput.copy();
        var built = EfficientSort.heapBuild(a);
        Assert.isTrue(built == a, label + ": heapBuild should keep identity");
        Assert.isTrue(heapProperty(a, a.length), label + ": parent >= children after build");
        Assert.isTrue(sameFrequencies(standardInput, a), label + ": build should keep frequencies");
        var n = a.length;
        while (n > 1) {
            var t = a[0];
            a[0] = a[n - 1];
            a[n - 1] = t;
            n--;
            EfficientSort.siftDown(a, n, 0);
            Assert.isTrue(heapProperty(a, n), label + ": parent >= children after extraction, n=" + n);
            var ok = true;
            for (i in n...a.length - 1) if (a[i] > a[i + 1]) ok = false;
            for (i in 0...n) if (n < a.length && a[i] > a[n]) ok = false;
            Assert.isTrue(ok, label + ": suffix sorted and prefix <= suffix, n=" + n);
        }
    }

    public function testHeapInvariantsEvenSize():Void {
        checkHeap("heap even", [4, 2, 1, 3]);
        checkHeap("heap even dup", [4, 10, 3, 5, 1, 4]);
    }

    public function testHeapInvariantsOddSize():Void {
        checkHeap("heap odd", [3, 1, 2]);
        checkHeap("heap odd neg", [0, -5, 7, -2, 3]);
    }

    // ===== Heap test surface: edges and invalid calls =====

    public function testHeapBuildEdges():Void {
        var empty:Array<Int> = [];
        var builtEmpty = EfficientSort.heapBuild(empty);
        Assert.isTrue(builtEmpty == empty, "heapBuild should keep the empty identity");
        Assert.equals(0, (builtEmpty : Array<Int>).length, "heapBuild should keep the empty length");

        var single = [7];
        var builtSingle = EfficientSort.heapBuild(single);
        Assert.isTrue(builtSingle == single, "heapBuild should keep the singleton identity");
        Assert.same([7], builtSingle, "heapBuild should keep the singleton content");

        Assert.isNull(EfficientSort.heapBuild(null), "heapBuild of absent should be absent");
    }

    public function testSiftDownGuardsAndValidCall():Void {
        var values = [4, 2, 1, 3];
        Assert.isNull(EfficientSort.siftDown(null, 0, 0), "siftDown of absent should be absent");
        Assert.isNull(EfficientSort.siftDown(values, 0, 0), "siftDown should reject n = 0");
        Assert.isNull(EfficientSort.siftDown(values, 5, 0), "siftDown should reject n beyond the length");
        Assert.isNull(EfficientSort.siftDown(values, 4, -1), "siftDown should reject a negative root");
        Assert.isNull(EfficientSort.siftDown(values, 2, 2), "siftDown should reject root equal to n");
        Assert.same([4, 2, 1, 3], values, "invalid siftDown calls should not mutate the array");

        var valid = [1, 5, 3];
        var repaired = EfficientSort.siftDown(valid, 3, 0);
        Assert.isTrue(repaired == valid, "a valid siftDown should keep the identity");
        Assert.isTrue(heapProperty(valid, 3), "a valid siftDown should restore the max-heap");
    }

    // ===== Red-black tree (LLRB) =====

    // Returns black height, or -1 on violation; accumulates total counts.
    function checkNode(n:Null<RedBlackNode>, lo:Null<Int>, hi:Null<Int>, acc:Array<Int>, label:String):Int {
        if (n == null) return 1;
        var k = EfficientSort.rbKey(n);
        Assert.isTrue(lo == null || k > lo, label + ": BST lower bound");
        Assert.isTrue(hi == null || k < hi, label + ": BST upper bound");
        Assert.isTrue(EfficientSort.rbCount(n) > 0, label + ": count should be positive");
        acc[0] += EfficientSort.rbCount(n);
        var l = EfficientSort.rbLeft(n);
        var r = EfficientSort.rbRight(n);
        if (EfficientSort.rbIsRed(n)) {
            Assert.isFalse(l != null && EfficientSort.rbIsRed(l), label + ": no red-red (left)");
            Assert.isFalse(r != null && EfficientSort.rbIsRed(r), label + ": no red-red (right)");
        }
        Assert.isFalse(r != null && EfficientSort.rbIsRed(r), label + ": LLRB has no red right links");
        var hl = checkNode(l, lo, k, acc, label);
        var hr = checkNode(r, k, hi, acc, label);
        Assert.equals(hl, hr, label + ": equal black height");
        return hl + (EfficientSort.rbIsRed(n) ? 0 : 1);
    }

    function checkTree(standardInput:Array<Int>, standardOutput:Array<Int>):Void {
        var tree = EfficientSort.rbEmpty();
        Assert.notNull(tree, "rbEmpty should return a tree");
        Assert.isNull(EfficientSort.rbRoot(tree), "empty tree should have no root");
        Assert.same([], EfficientSort.rbToSequence(tree), "empty tree should emit []");
        for (i in 0...standardInput.length) {
            var label = "tree " + standardInput + " after insert #" + (i + 1);
            tree = EfficientSort.rbInsert(tree, standardInput[i]);
            var root = EfficientSort.rbRoot(tree);
            Assert.notNull(root, label + ": root should exist");
            if (root == null) return;
            Assert.isFalse(EfficientSort.rbIsRed(root), label + ": root should be black");
            var acc = [0];
            checkNode(root, null, null, acc, label);
            Assert.equals(i + 1, acc[0], label + ": counts should sum to insertions");
        }
        Assert.same(standardOutput, EfficientSort.rbToSequence(tree), "tree " + standardInput + " in-order should match");
    }

    public function testTreeReferenceCases():Void {
        checkTree([1, 2], [1, 2]);
        checkTree([3, 2, 1], [1, 2, 3]);
        checkTree([3, 1, 2], [1, 2, 3]);
        checkTree([1, 2, 3, 4, 5, 6, 7], [1, 2, 3, 4, 5, 6, 7]);
        checkTree([7, 6, 5, 4, 3, 2, 1], [1, 2, 3, 4, 5, 6, 7]);
        checkTree([2, 2, 1, 3, 2], [1, 2, 2, 2, 3]);
    }

    public function testTreeAbsentSurface():Void {
        Assert.isNull(EfficientSort.rbInsert(null, 5), "rbInsert of absent should be absent, not a fresh tree");
        Assert.isNull(EfficientSort.rbToSequence(null), "rbToSequence of absent should be absent, not []");
        Assert.isNull(EfficientSort.rbRoot(null), "rbRoot of absent should be absent");

        var tree = EfficientSort.rbEmpty();
        Assert.isNull(EfficientSort.rbRoot(tree), "an empty tree should start with no root");
        tree = EfficientSort.rbInsert(tree, 5);
        Assert.notNull(tree, "rbInsert of a present empty tree should still produce a tree");
        Assert.notNull(EfficientSort.rbRoot(tree), "inserting 5 into an empty tree should give it a root");
        Assert.equals(5, EfficientSort.rbKey(EfficientSort.rbRoot(tree)), "the single root should hold 5");
        Assert.equals(1, EfficientSort.rbCount(EfficientSort.rbRoot(tree)), "the single root should count 1");
        Assert.isFalse(EfficientSort.rbIsRed(EfficientSort.rbRoot(tree)), "a lone root should be black");
        Assert.isNull(EfficientSort.rbLeft(EfficientSort.rbRoot(tree)), "a lone root should have no left child");
        Assert.isNull(EfficientSort.rbRight(EfficientSort.rbRoot(tree)), "a lone root should have no right child");
        Assert.same([5], EfficientSort.rbToSequence(tree), "a lone root should emit [5]");
    }
}
