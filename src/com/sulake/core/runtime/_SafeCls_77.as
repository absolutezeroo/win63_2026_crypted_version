package com.sulake.core.runtime
{
   [SecureSWF(rename="true")]
   public class _SafeCls_77 implements _SafeCls_46
   {
      
      public function _SafeCls_77()
      {
         super();
      }
      
      public function logError(param1:String, param2:Boolean, param3:int = -1, param4:Error = null) : void
      {
         _SafeCls_51.log(param1,param4 != null ? param4.getStackTrace() : "");
      }
      
      public function set errorLogger(param1:_SafeCls_59) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_46 = "_-z1Z"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_59 = "_-cs"
 * @identifier _SafeCls_77 = "_-nc"
 */
