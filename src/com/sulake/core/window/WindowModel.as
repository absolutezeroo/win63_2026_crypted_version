package com.sulake.core.window
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class WindowModel implements _SafeCls_47
   {
      
      private static var POINT_ZERO:Point = new Point(0,0);
      
      protected var _offsetX:int;
      
      protected var _offsetY:int;
      
      protected var _SafeStr_4555:int;
      
      protected var _SafeStr_4557:int;
      
      protected var _SafeStr_4563:int;
      
      protected var _SafeStr_4567:int;
      
      protected var _SafeStr_5056:Rectangle;
      
      protected var _SafeStr_4599:Rectangle;
      
      protected var _SafeStr_4861:Rectangle;
      
      protected var _SafeStr_4879:Rectangle;
      
      protected var _context:WindowContext;
      
      protected var _background:Boolean = false;
      
      protected var _fillColor:uint = 16777215;
      
      protected var _SafeStr_8593:ColorTransform;
      
      protected var _alphaColor:uint;
      
      protected var _SafeStr_5838:uint = 10;
      
      protected var _ignoreMouseEvents:Boolean = false;
      
      protected var _SafeStr_6585:Boolean = true;
      
      protected var _SafeStr_5208:Boolean = true;
      
      protected var _SafeStr_5600:Number = 1;
      
      protected var _SafeStr_4575:uint;
      
      protected var _SafeStr_4597:uint;
      
      protected var _style:uint;
      
      protected var _SafeStr_4778:uint;
      
      protected var _caption:String = "";
      
      protected var _name:String;
      
      protected var _SafeStr_4872:uint;
      
      protected var _SafeStr_5149:Array;
      
      protected var _disposed:Boolean = false;
      
      protected var _SafeStr_6133:String = "";
      
      public function WindowModel(param1:uint, param2:String, param3:uint, param4:uint, param5:uint, param6:WindowContext, param7:Rectangle, param8:Array = null, param9:String = "")
      {
         super();
         _SafeStr_4872 = param1;
         _name = param2;
         _SafeStr_4778 = param3;
         _SafeStr_4575 = param5;
         _SafeStr_4597 = 0;
         _style = param4;
         _SafeStr_5149 = param8;
         _context = param6;
         _SafeStr_6133 = param9;
         _SafeStr_4555 = param7.x;
         _SafeStr_4557 = param7.y;
         _SafeStr_4563 = param7.width;
         _SafeStr_4567 = param7.height;
         _SafeStr_5056 = param7.clone();
         _SafeStr_4599 = param7.clone();
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get width() : int
      {
         return _SafeStr_4563;
      }
      
      public function get height() : int
      {
         return _SafeStr_4567;
      }
      
      public function get position() : Point
      {
         return new Point(_SafeStr_4555,_SafeStr_4557);
      }
      
      public function get rectangle() : Rectangle
      {
         return new Rectangle(_SafeStr_4555,_SafeStr_4557,_SafeStr_4563,_SafeStr_4567);
      }
      
      public function get context() : _SafeCls_1954
      {
         return _context;
      }
      
      public function get mouseThreshold() : uint
      {
         return _SafeStr_5838;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get background() : Boolean
      {
         return _background;
      }
      
      public function get clipping() : Boolean
      {
         return _SafeStr_6585;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public function get color() : uint
      {
         return _fillColor;
      }
      
      public function get alpha() : uint
      {
         return _alphaColor >>> 24;
      }
      
      public function get blend() : Number
      {
         return _SafeStr_5600;
      }
      
      public function get param() : uint
      {
         return _SafeStr_4575;
      }
      
      public function get state() : uint
      {
         return _SafeStr_4597;
      }
      
      public function get style() : uint
      {
         return _style;
      }
      
      public function get type() : uint
      {
         return _SafeStr_4778;
      }
      
      public function get caption() : String
      {
         return _caption;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get tags() : Array
      {
         return _SafeStr_5149 ? _SafeStr_5149 : (_SafeStr_5149 = []);
      }
      
      public function get left() : int
      {
         return _SafeStr_4555;
      }
      
      public function get top() : int
      {
         return _SafeStr_4557;
      }
      
      public function get right() : int
      {
         return _SafeStr_4555 + _SafeStr_4563;
      }
      
      public function get bottom() : int
      {
         return _SafeStr_4557 + _SafeStr_4567;
      }
      
      public function get renderingX() : int
      {
         return _offsetX + _SafeStr_4555;
      }
      
      public function get renderingY() : int
      {
         return _offsetY + _SafeStr_4557;
      }
      
      public function get renderingWidth() : int
      {
         return _SafeStr_4563 + Math.abs(etchingPoint.x);
      }
      
      public function get renderingHeight() : int
      {
         return _SafeStr_4567 + Math.abs(etchingPoint.y);
      }
      
      public function get renderingRectangle() : Rectangle
      {
         return new Rectangle(renderingX,renderingY,renderingWidth,renderingHeight);
      }
      
      public function get etchingPoint() : Point
      {
         return POINT_ZERO;
      }
      
      public function get dynamicStyle() : String
      {
         return _SafeStr_6133;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _context = null;
            _SafeStr_4597 = 1073741824;
            _SafeStr_5149 = null;
            _SafeStr_4555 = _SafeStr_4557 = _SafeStr_4563 = _SafeStr_4567 = 0;
         }
      }
      
      public function invalidate(param1:Rectangle = null) : void
      {
      }
      
      public function getInitialWidth() : int
      {
         return _SafeStr_5056.width;
      }
      
      public function getInitialHeight() : int
      {
         return _SafeStr_5056.height;
      }
      
      public function getPreviousWidth() : int
      {
         return _SafeStr_4599.width;
      }
      
      public function getPreviousHeight() : int
      {
         return _SafeStr_4599.height;
      }
      
      public function getMinimizedWidth() : int
      {
         return _SafeStr_4861 ? _SafeStr_4861.width : 0;
      }
      
      public function getMinimizedHeight() : int
      {
         return _SafeStr_4861 ? _SafeStr_4861.height : 0;
      }
      
      public function getMaximizedWidth() : int
      {
         return _SafeStr_4879 ? _SafeStr_4879.width : 2147483647;
      }
      
      public function getMaximizedHeight() : int
      {
         return _SafeStr_4879 ? _SafeStr_4879.height : 2147483647;
      }
      
      public function testTypeFlag(param1:uint, param2:uint = 0) : Boolean
      {
         if(param2 > 0)
         {
            return (_SafeStr_4778 & param2 ^ param1) == 0;
         }
         return (_SafeStr_4778 & param1) == param1;
      }
      
      public function testStateFlag(param1:uint, param2:uint = 0) : Boolean
      {
         if(param2 > 0)
         {
            return (_SafeStr_4597 & param2 ^ param1) == 0;
         }
         return (_SafeStr_4597 & param1) == param1;
      }
      
      public function testStyleFlag(param1:uint, param2:uint = 0) : Boolean
      {
         if(param2 > 0)
         {
            return (_style & param2 ^ param1) == 0;
         }
         return (_style & param1) == param1;
      }
      
      public function testParamFlag(param1:uint, param2:uint = 0) : Boolean
      {
         if(param2 > 0)
         {
            return (_SafeStr_4575 & param2 ^ param1) == 0;
         }
         return (_SafeStr_4575 & param1) == param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4563 = "_-11l"
 * @identifier _SafeStr_4567 = "_-92k"
 * @identifier _SafeStr_4575 = "_-R1F"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4599 = "_-A2W"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4861 = "_-B1c"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4879 = "_-72b"
 * @identifier _SafeStr_5056 = "_-Y2b"
 * @identifier _SafeStr_5149 = "_-9C"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_5600 = "_-D2X"
 * @identifier _SafeStr_5838 = "_-IV"
 * @identifier _SafeStr_6133 = "_-52g"
 * @identifier _SafeStr_6585 = "_-Jr"
 * @identifier _SafeStr_8593 = "_-s1z"
 */
