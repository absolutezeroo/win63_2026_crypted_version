package com.sulake.habbo.room.object.visualization.data
{
   public class _SafeCls_3312
   {
      
      public static const DEFAULT_TAG:String = "";
      
      public static const DEFAULT_INK:int = 0;
      
      public static const DEFAULT_ALPHA:int = 255;
      
      public static const DEFAULT_IGNORE_MOUSE:Boolean = false;
      
      public static const DEFAULT_X_OFFSET:int = 0;
      
      public static const DEFAULT_Y_OFFSET:int = 0;
      
      public static const DEFAULT_Z_OFFSET:int = 0;
      
      public static const INK_ADD:int = 1;
      
      public static const INK_SUBTRACT:int = 2;
      
      public static const INK_DARKEN:int = 3;
      
      public static const INK_DIFFERENCE:int = 4;
      
      public static const INK_MULTIPLY:int = 5;
      
      public static const INK_INVERT:int = 6;
      
      public static const INK_SCREEN:int = 7;
      
      private var _SafeStr_8499:String = "";
      
      private var _SafeStr_8779:int = 0;
      
      private var _alpha:int = 255;
      
      private var _ignoreMouse:Boolean = false;
      
      private var _SafeStr_9386:int = 0;
      
      private var _SafeStr_10073:int = 0;
      
      private var _SafeStr_10114:Number = 0;
      
      public function _SafeCls_3312()
      {
         super();
      }
      
      public function set tag(param1:String) : void
      {
         _SafeStr_8499 = param1;
      }
      
      public function get tag() : String
      {
         return _SafeStr_8499;
      }
      
      public function set ink(param1:int) : void
      {
         _SafeStr_8779 = param1;
      }
      
      public function get ink() : int
      {
         return _SafeStr_8779;
      }
      
      public function set alpha(param1:int) : void
      {
         _alpha = param1;
      }
      
      public function get alpha() : int
      {
         return _alpha;
      }
      
      public function set ignoreMouse(param1:Boolean) : void
      {
         _ignoreMouse = param1;
      }
      
      public function get ignoreMouse() : Boolean
      {
         return _ignoreMouse;
      }
      
      public function set xOffset(param1:int) : void
      {
         _SafeStr_9386 = param1;
      }
      
      public function get xOffset() : int
      {
         return _SafeStr_9386;
      }
      
      public function set yOffset(param1:int) : void
      {
         _SafeStr_10073 = param1;
      }
      
      public function get yOffset() : int
      {
         return _SafeStr_10073;
      }
      
      public function set zOffset(param1:Number) : void
      {
         _SafeStr_10114 = param1;
      }
      
      public function get zOffset() : Number
      {
         return _SafeStr_10114;
      }
      
      public function copyValues(param1:_SafeCls_3312) : void
      {
         if(param1 != null)
         {
            tag = param1.tag;
            ink = param1.ink;
            alpha = param1.alpha;
            ignoreMouse = param1.ignoreMouse;
            xOffset = param1.xOffset;
            yOffset = param1.yOffset;
            zOffset = param1.zOffset;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3312 = "_-Ow"
 * @identifier _SafeStr_8499 = "_-r3"
 * @identifier _SafeStr_8779 = "_-B26"
 * @identifier _SafeStr_9386 = "_-i13"
 * @identifier _SafeStr_10073 = "_-W1o"
 * @identifier _SafeStr_10114 = "_-K2d"
 */
