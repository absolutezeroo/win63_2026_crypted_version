package com.sulake.habbo.roomevents.wired_setup
{
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_2977;
   
   public class WrappedSourceTypeListener implements _SafeCls_2977
   {
      
      private var _SafeStr_4896:DefaultElement;
      
      private var _SafeStr_4872:int;
      
      public function WrappedSourceTypeListener(param1:DefaultElement, param2:int)
      {
         super();
         _SafeStr_4896 = param1;
         _SafeStr_4872 = param2;
      }
      
      public function set sourceType(param1:int) : void
      {
         _SafeStr_4896.roomEvents.wiredCtrl.setMergedSourceType(_SafeStr_4872,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2977 = "_-11A"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4896 = "_-P1X"
 */
