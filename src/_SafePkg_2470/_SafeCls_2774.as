package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2774 implements IMessageParser
   {
      
      private var _groupId:int;
      
      private var _SafeStr_4957:int;
      
      private var _amount:int;
      
      private var _SafeStr_8581:Array;
      
      public function _SafeCls_2774()
      {
         super();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_4957;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get threads() : Array
      {
         return _SafeStr_8581;
      }
      
      public function flush() : Boolean
      {
         _groupId = -1;
         _SafeStr_4957 = -1;
         _amount = -1;
         _SafeStr_8581 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _groupId = param1.readInteger();
         _SafeStr_4957 = param1.readInteger();
         _amount = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < amount)
         {
            _SafeStr_8581.push(_SafeCls_3284.readFromMessage(param1));
            _loc2_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2774 = "_-Q1X"
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4957 = "_-L12"
 * @identifier _SafeStr_8581 = "_-P1Z"
 */
