package _SafePkg_1960
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3311 implements IMessageComposer
   {
      
      private var _SafeStr_10043:int;
      
      public function _SafeCls_3311(param1:int)
      {
         super();
         _SafeStr_10043 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_10043];
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3311 = "_-G7"
 * @identifier _SafePkg_1960 = "_-ik"
 * @identifier _SafeStr_10043 = "_-a2j"
 */
