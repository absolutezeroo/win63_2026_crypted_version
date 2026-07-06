package _SafePkg_2056
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3848 implements IMessageParser
   {
      
      private var _messages:Vector.<_SafeCls_2648>;
      
      public function _SafeCls_3848()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _messages = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _messages = new Vector.<_SafeCls_2648>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _messages.push(new _SafeCls_2648(param1));
            _loc3_ += 1;
         }
         return true;
      }
      
      public function get messages() : Vector.<_SafeCls_2648>
      {
         return _messages;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2648 = "_-MS"
 * @identifier _SafeCls_3848 = "_-uc"
 * @identifier _SafePkg_2056 = "_-b11"
 */
