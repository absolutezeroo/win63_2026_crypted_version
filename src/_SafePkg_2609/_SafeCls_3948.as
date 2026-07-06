package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3948 implements IMessageComposer
   {
      
      private var _SafeStr_6628:int;
      
      public function _SafeCls_3948(param1:int)
      {
         super();
         _SafeStr_6628 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6628];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3948 = "_-FD"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_6628 = "_-fh"
 */
