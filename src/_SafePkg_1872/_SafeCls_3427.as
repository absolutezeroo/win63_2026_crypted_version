package _SafePkg_1872
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3427 implements IMessageComposer
   {
      
      private var _SafeStr_7612:int;
      
      public function _SafeCls_3427(param1:int)
      {
         super();
         _SafeStr_7612 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7612];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3427 = "_-Z2I"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_7612 = "_-V23"
 */
