package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3813 implements IMessageParser
   {
      
      private var _groupId:int;
      
      private var _SafeStr_7734:_SafeCls_3284;
      
      public function _SafeCls_3813()
      {
         super();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get thread() : _SafeCls_3284
      {
         return _SafeStr_7734;
      }
      
      public function flush() : Boolean
      {
         _groupId = -1;
         _SafeStr_7734 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _groupId = param1.readInteger();
         _SafeStr_7734 = _SafeCls_3284.readFromMessage(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafeCls_3813 = "_-L2d"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_7734 = "_-f"
 */
