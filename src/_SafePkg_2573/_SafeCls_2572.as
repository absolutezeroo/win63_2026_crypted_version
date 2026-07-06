package _SafePkg_2573
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.util.Byte;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2572 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2572(param1:int)
      {
         super();
         _SafeStr_4642.push(new Byte(param1));
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         this._SafeStr_4642 = null;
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
 * @identifier _SafeCls_2572 = "_-o11"
 * @identifier _SafePkg_2573 = "_-R1Q"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
