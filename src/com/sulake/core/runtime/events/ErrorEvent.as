package com.sulake.core.runtime.events
{
   public class ErrorEvent extends WarningEvent
   {
      
      protected var _SafeStr_4689:int;
      
      protected var _SafeStr_8405:Boolean;
      
      protected var _SafeStr_6474:Error;
      
      public function ErrorEvent(param1:String, param2:String, param3:Boolean, param4:int, param5:Error = null)
      {
         _SafeStr_8405 = param3;
         _SafeStr_4689 = param4;
         _SafeStr_6474 = param5;
         super(param1,param2);
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get critical() : Boolean
      {
         return _SafeStr_8405;
      }
      
      public function get error() : Error
      {
         return _SafeStr_6474;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_6474 = "_-Q10"
 * @identifier _SafeStr_8405 = "_-r1n"
 */
