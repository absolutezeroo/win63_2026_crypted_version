package _SafePkg_2176
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3915 implements IMessageComposer
   {
      
      private var _SafeStr_6926:int;
      
      public function _SafeCls_3915(param1:int)
      {
         super();
         _SafeStr_6926 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6926];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3915 = "_-U2e"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_6926 = "_-F1a"
 */
