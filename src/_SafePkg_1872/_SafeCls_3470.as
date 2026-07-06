package _SafePkg_1872
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3470 implements IMessageComposer
   {
      
      private var _SafeStr_9875:int;
      
      public function _SafeCls_3470(param1:int)
      {
         super();
         _SafeStr_9875 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9875];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3470 = "_-TL"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_9875 = "_-D2q"
 */
