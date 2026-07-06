package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_1728;
   
   use namespace friend;
   
   public class MoveBy extends MoveTo
   {
      
      public function MoveBy(param1:_SafeCls_1728, param2:int, param3:int, param4:int)
      {
         super(param1,param2,param3,param4);
      }
      
      override friend function start() : void
      {
         _SafeStr_7150 = target.x + _SafeStr_7150;
         _SafeStr_7511 = target.y + _SafeStr_7511;
         super.friend::start();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_7150 = "_-id"
 * @identifier _SafeStr_7511 = "_-ZJ"
 */
