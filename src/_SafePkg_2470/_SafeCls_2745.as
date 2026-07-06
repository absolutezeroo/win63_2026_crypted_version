package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2745 implements IMessageParser
   {
      
      private var _listCode:int;
      
      private var _totalAmount:int;
      
      private var _SafeStr_4957:int;
      
      private var _amount:int;
      
      private var _forums:Array;
      
      public function _SafeCls_2745()
      {
         super();
      }
      
      public function get listCode() : int
      {
         return _listCode;
      }
      
      public function get totalAmount() : int
      {
         return _totalAmount;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_4957;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get forums() : Array
      {
         return _forums;
      }
      
      public function flush() : Boolean
      {
         _forums = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _listCode = param1.readInteger();
         _totalAmount = param1.readInteger();
         _SafeStr_4957 = param1.readInteger();
         _amount = param1.readInteger();
         _forums = [];
         _loc2_ = 0;
         while(_loc2_ < amount)
         {
            _forums.push(_SafeCls_3303.readFromMessage(param1));
            _loc2_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2745 = "_-H4"
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4957 = "_-L12"
 */
