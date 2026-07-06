package _SafePkg_3677
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3676 implements IMessageComposer
   {
      
      private var _SafeStr_10269:int;
      
      public function _SafeCls_3676(param1:int)
      {
         super();
         this._SafeStr_10269 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_10269];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3676 = "_-kW"
 * @identifier _SafePkg_3677 = "_-t1a"
 * @identifier _SafeStr_10269 = "_-b1b"
 */
