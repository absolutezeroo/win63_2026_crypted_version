package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3960 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      public function _SafeCls_3960(param1:int)
      {
         super();
         _SafeStr_4841 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3960 = "_-g12"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4841 = "_-jU"
 */
