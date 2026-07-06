package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2734 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      public function _SafeCls_2734(param1:int)
      {
         super();
         _SafeStr_4841 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2734 = "_-r1D"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4841 = "_-jU"
 */
