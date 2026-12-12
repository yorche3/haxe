import utest.UTest;
import test.EfficientSortTest;

class RunTests {
    static public function main():Void {
        UTest.run([new EfficientSortTest()]);
    }
}
