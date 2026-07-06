package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2834 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int = 0;
      
      public function _SafeCls_2834(param1:int)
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
 * @identifier _SafeCls_2834 = "_-o16"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4841 = "_-jU"
 */
