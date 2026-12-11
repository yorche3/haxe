package src;

@:allow(src.EfficientSort)
class RedBlackNode {
    private var key:Int;
    private var count:Int;
    private var red:Bool;
    private var left:Null<RedBlackNode>;
    private var right:Null<RedBlackNode>;

    private function new(value:Int) {
        key = value;
        count = 1;
        red = true;
        left = null;
        right = null;
    }
}
