package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2469 implements IMessageParser
   {
      
      private var _groupId:int;
      
      private var _SafeStr_4866:int;
      
      private var _SafeStr_4957:int;
      
      private var _amount:int;
      
      private var _messages:Array;
      
      public function _SafeCls_2469()
      {
         super();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get threadId() : int
      {
         return _SafeStr_4866;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_4957;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get messages() : Array
      {
         return _messages;
      }
      
      public function flush() : Boolean
      {
         _groupId = -1;
         _SafeStr_4866 = -1;
         _SafeStr_4957 = -1;
         _amount = -1;
         _messages = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_3561 = null;
         _groupId = param1.readInteger();
         _SafeStr_4866 = param1.readInteger();
         _SafeStr_4957 = param1.readInteger();
         _amount = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _amount)
         {
            _loc3_ = _SafeCls_3561.readFromMessage(param1);
            _loc3_.groupID = _groupId;
            _loc3_.threadId = _SafeStr_4866;
            _messages.push(_loc3_);
            _loc2_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2469 = "_-r1i"
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4866 = "_-rM"
 * @identifier _SafeStr_4957 = "_-L12"
 */
