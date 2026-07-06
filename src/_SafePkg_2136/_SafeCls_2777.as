package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2777 implements IMessageComposer
   {
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      public function _SafeCls_2777(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_7746 = param1;
         _SafeStr_4555 = param2;
         _SafeStr_4557 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7746,_SafeStr_4555,_SafeStr_4557];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2777 = "_-q1h"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
