package com.sulake.habbo.navigator.domain
{
   import com.sulake.core.window._SafeCls_1828;
   
   public class RoomLayout
   {
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_9473:int;
      
      private var _name:String;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      public function RoomLayout(param1:int, param2:int, param3:String)
      {
         super();
         _SafeStr_6012 = param1;
         _SafeStr_9473 = param2;
         _name = param3;
      }
      
      public function get requiredClubLevel() : int
      {
         return _SafeStr_6012;
      }
      
      public function get tileSize() : int
      {
         return _SafeStr_9473;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get view() : _SafeCls_1828
      {
         return _SafeStr_4550;
      }
      
      public function set view(param1:_SafeCls_1828) : void
      {
         _SafeStr_4550 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_9473 = "_-dV"
 */
