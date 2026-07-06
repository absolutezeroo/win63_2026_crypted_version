package com.sulake.habbo.room.utils
{
   import com.sulake.room.object.IRoomObjectController;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2069
   {
      
      private var _SafeStr_5216:IRoomObjectController;
      
      private var _SafeStr_9557:Boolean;
      
      public function _SafeCls_2069(param1:IRoomObjectController, param2:Boolean)
      {
         super();
         _SafeStr_5216 = param1;
         _SafeStr_9557 = param2;
      }
      
      public function get object() : IRoomObjectController
      {
         return _SafeStr_5216;
      }
      
      public function get groupBadge() : Boolean
      {
         return _SafeStr_9557;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2069 = "_-dp"
 * @identifier _SafeStr_5216 = "_-r1l"
 * @identifier _SafeStr_9557 = "_-Q1Y"
 */
