package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3063 implements IMessageComposer
   {
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      public function _SafeCls_3063(param1:int, param2:int)
      {
         super();
         _SafeStr_4555 = param1;
         _SafeStr_4557 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4555,_SafeStr_4557];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3063 = "_-m1s"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 */
