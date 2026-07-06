package _SafePkg_1891
{
   import _SafePkg_1731._SafeCls_1983;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2858 implements IMessageParser
   {
      
      private var _groupId:int;
      
      private var _SafeStr_7769:_SafeCls_1983;
      
      public function _SafeCls_2858()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7769 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _groupId = param1.readInteger();
         _SafeStr_7769 = new _SafeCls_1983(param1);
         return true;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get requester() : _SafeCls_1983
      {
         return _SafeStr_7769;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1983 = "_-q1F"
 * @identifier _SafeCls_2858 = "_-hS"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_7769 = "_-G1f"
 */
