package _SafePkg_1804
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1889 implements IMessageComposer, _SafeCls_47
   {
      
      private var flatId:String;
      
      public function _SafeCls_1889(param1:String)
      {
         super();
         this.flatId = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [flatId];
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1889 = "_-z7"
 * @identifier _SafePkg_1804 = "_-R2s"
 */
