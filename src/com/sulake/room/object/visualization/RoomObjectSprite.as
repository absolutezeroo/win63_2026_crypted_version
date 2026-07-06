package com.sulake.room.object.visualization
{
   import com.sulake.room.object.enum.RoomObjectSpriteType;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public final class RoomObjectSprite implements IRoomObjectSprite
   {
      
      private static var _SafeStr_8912:int = 0;
      
      private var _SafeStr_5171:BitmapData = null;
      
      private var _assetName:String = "";
      
      private var _libraryAssetName:String = "";
      
      private var _SafeStr_9669:String = null;
      
      private var _SafeStr_9120:String = null;
      
      private var _SafeStr_5208:Boolean = true;
      
      private var _SafeStr_8499:String = "";
      
      private var _alpha:int = 255;
      
      private var _color:int = 16777215;
      
      private var _blendMode:String = "normal";
      
      private var _flipH:Boolean = false;
      
      private var _flipV:Boolean = false;
      
      private var _SafeStr_4615:int = 0;
      
      private var _offset:Point = new Point(0,0);
      
      private var _width:int = 0;
      
      private var _SafeStr_4970:int = 0;
      
      private var _depth:Number = 0;
      
      private var _SafeStr_9154:int = 0;
      
      private var _varyingDepth:Boolean = false;
      
      private var _SafeStr_8422:int = 128;
      
      private var _SafeStr_8594:Boolean = false;
      
      private var _SafeStr_9753:Boolean = false;
      
      private var _SafeStr_4584:int = 0;
      
      private var _SafeStr_8786:int = 0;
      
      private var _filters:Array = null;
      
      protected var _SafeStr_7639:int = RoomObjectSpriteType.DEFAULT;
      
      private var _SafeStr_6938:String;
      
      public function RoomObjectSprite()
      {
         super();
         _SafeStr_8786 = _SafeStr_8912++;
      }
      
      public function dispose() : void
      {
         _SafeStr_5171 = null;
         _width = 0;
         _SafeStr_4970 = 0;
      }
      
      public function get asset() : BitmapData
      {
         return _SafeStr_5171;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
      
      public function get assetPosture() : String
      {
         return _SafeStr_9669;
      }
      
      public function set assetPosture(param1:String) : void
      {
         _SafeStr_9669 = param1;
      }
      
      public function get assetGesture() : String
      {
         return _SafeStr_9120;
      }
      
      public function set assetGesture(param1:String) : void
      {
         _SafeStr_9120 = param1;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public function get tag() : String
      {
         return _SafeStr_8499;
      }
      
      public function get alpha() : int
      {
         return _alpha;
      }
      
      public function get color() : int
      {
         return _color;
      }
      
      public function get blendMode() : String
      {
         return _blendMode;
      }
      
      public function get flipV() : Boolean
      {
         return _flipV;
      }
      
      public function get flipH() : Boolean
      {
         return _flipH;
      }
      
      public function get direction() : int
      {
         return _SafeStr_4615;
      }
      
      public function get offsetX() : int
      {
         return _offset.x;
      }
      
      public function get offsetY() : int
      {
         return _offset.y;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
      
      public function get relativeDepth() : Number
      {
         return _depth;
      }
      
      public function get varyingDepth() : Boolean
      {
         return _varyingDepth;
      }
      
      public function get clickHandling() : Boolean
      {
         return _SafeStr_8594;
      }
      
      public function get instanceId() : int
      {
         return _SafeStr_8786;
      }
      
      public function get updateId() : int
      {
         return _SafeStr_4584;
      }
      
      public function get filters() : Array
      {
         return _filters;
      }
      
      public function get spriteType() : int
      {
         return _SafeStr_7639;
      }
      
      public function get objectType() : String
      {
         return _SafeStr_6938;
      }
      
      public function set objectType(param1:String) : void
      {
         _SafeStr_6938 = param1;
      }
      
      public function get planeId() : int
      {
         return _SafeStr_9154;
      }
      
      public function set planeId(param1:int) : void
      {
         _SafeStr_9154 = param1;
      }
      
      public function set spriteType(param1:int) : void
      {
         _SafeStr_7639 = param1;
      }
      
      public function set asset(param1:BitmapData) : void
      {
         if(param1 == _SafeStr_5171)
         {
            return;
         }
         if(param1 != null)
         {
            _width = param1.width;
            _SafeStr_4970 = param1.height;
         }
         _SafeStr_5171 = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set assetName(param1:String) : void
      {
         if(param1 == _assetName)
         {
            return;
         }
         _assetName = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(param1 == _SafeStr_5208)
         {
            return;
         }
         _SafeStr_5208 = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set tag(param1:String) : void
      {
         if(param1 == _SafeStr_8499)
         {
            return;
         }
         _SafeStr_8499 = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set alpha(param1:int) : void
      {
         param1 &= 255;
         if(param1 == _alpha)
         {
            return;
         }
         _alpha = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set color(param1:int) : void
      {
         param1 &= 16777215;
         if(param1 == _color)
         {
            return;
         }
         _color = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set blendMode(param1:String) : void
      {
         if(param1 == _blendMode)
         {
            return;
         }
         _blendMode = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set filters(param1:Array) : void
      {
         if(param1 == _filters)
         {
            return;
         }
         _filters = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set flipH(param1:Boolean) : void
      {
         if(param1 == _flipH)
         {
            return;
         }
         _flipH = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set flipV(param1:Boolean) : void
      {
         if(param1 == _flipV)
         {
            return;
         }
         _flipV = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set direction(param1:int) : void
      {
         _SafeStr_4615 = param1;
      }
      
      public function set offsetX(param1:int) : void
      {
         if(param1 == _offset.x)
         {
            return;
         }
         _offset.x = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set offsetY(param1:int) : void
      {
         if(param1 == _offset.y)
         {
            return;
         }
         _offset.y = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set relativeDepth(param1:Number) : void
      {
         if(param1 == _depth)
         {
            return;
         }
         _depth = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set varyingDepth(param1:Boolean) : void
      {
         if(param1 == _varyingDepth)
         {
            return;
         }
         _varyingDepth = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function set clickHandling(param1:Boolean) : void
      {
         if(_SafeStr_8594 == param1)
         {
            return;
         }
         _SafeStr_8594 = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function get alphaTolerance() : int
      {
         return _SafeStr_8422;
      }
      
      public function set alphaTolerance(param1:int) : void
      {
         if(_SafeStr_8422 == param1)
         {
            return;
         }
         _SafeStr_8422 = param1;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function get libraryAssetName() : String
      {
         return _libraryAssetName;
      }
      
      public function set libraryAssetName(param1:String) : void
      {
         _libraryAssetName = param1;
      }
      
      public function get skipMouseHandling() : Boolean
      {
         return _SafeStr_9753;
      }
      
      public function set skipMouseHandling(param1:Boolean) : void
      {
         _SafeStr_9753 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4584 = "_-Lg"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5171 = "_-aU"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_6938 = "_-a1k"
 * @identifier _SafeStr_7639 = "_-x1W"
 * @identifier _SafeStr_8422 = "_-Tv"
 * @identifier _SafeStr_8499 = "_-r3"
 * @identifier _SafeStr_8594 = "_-Y11"
 * @identifier _SafeStr_8786 = "_-t1G"
 * @identifier _SafeStr_8912 = "_-82R"
 * @identifier _SafeStr_9120 = "_-oj"
 * @identifier _SafeStr_9154 = "_-z1P"
 * @identifier _SafeStr_9669 = "_-WZ"
 * @identifier _SafeStr_9753 = "_-H2A"
 */
