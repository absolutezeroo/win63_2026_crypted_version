package _SafePkg_2064
{
   import _SafePkg_2008._SafeCls_3104;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4150 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_3104;
      
      public function _SafeCls_4150()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_4556 = new _SafeCls_3104(param1);
         return true;
      }
      
      public function get data() : _SafeCls_3104
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3104 = "_-du"
 * @identifier _SafeCls_4150 = "_-v1f"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
