package _SafePkg_1727
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2971 implements IMessageComposer
   {
      
      private var _username:String;
      
      public function _SafeCls_2971(param1:String)
      {
         super();
         _username = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_username];
      }
      
      public function dispose() : void
      {
         _username = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2971 = "_-3T"
 * @identifier _SafePkg_1727 = "_-Q"
 */
