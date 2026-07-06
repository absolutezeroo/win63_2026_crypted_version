package _SafePkg_1749
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2558 implements IMessageComposer
   {
      
      private var _SafeStr_8857:int;
      
      public function _SafeCls_2558(param1:int)
      {
         super();
         _SafeStr_8857 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_8857];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2558 = "_-a1s"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_8857 = "_-H1F"
 */
