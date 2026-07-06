package com.sulake.room.renderer.utils
{
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.ISortableSprite;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4390 implements ISortableSprite
   {
      
      public static const _SafeStr_11536:Number = 100000000;
      
      private var _SafeStr_4555:Number = 0;
      
      private var _SafeStr_4557:Number = 0;
      
      private var _SafeStr_4713:Number = 0;
      
      public var name:String = "";
      
      private var _SafeStr_5599:IRoomObjectSprite = null;
      
      public function _SafeCls_4390()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_5599 = null;
         _SafeStr_4713 = -100000000;
      }
      
      public function get x() : Number
      {
         return _SafeStr_4555;
      }
      
      public function set x(param1:Number) : void
      {
         _SafeStr_4555 = param1;
      }
      
      public function get y() : Number
      {
         return _SafeStr_4557;
      }
      
      public function set y(param1:Number) : void
      {
         _SafeStr_4557 = param1;
      }
      
      public function get z() : Number
      {
         return _SafeStr_4713;
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_4713 = param1;
      }
      
      public function get sprite() : IRoomObjectSprite
      {
         return _SafeStr_5599;
      }
      
      public function set sprite(param1:IRoomObjectSprite) : void
      {
         _SafeStr_5599 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4390 = "_-e4"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4713 = "_-x1l"
 * @identifier _SafeStr_5599 = "_-P2l"
 * @identifier _SafeStr_11536 = "_-92m"
 */
