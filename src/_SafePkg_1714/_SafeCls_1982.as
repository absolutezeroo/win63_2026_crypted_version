package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_3272;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1982 implements IMessageParser
   {
      
      private var _offers:Array;
      
      private var _SafeStr_6692:int;
      
      public function _SafeCls_1982()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _offers = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _offers = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _offers.push(new _SafeCls_3272(param1));
            _loc3_++;
         }
         _SafeStr_6692 = param1.readInteger();
         return true;
      }
      
      public function get offers() : Array
      {
         return _offers;
      }
      
      public function get source() : int
      {
         return _SafeStr_6692;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1982 = "_-j7"
 * @identifier _SafeCls_3272 = "_-ZP"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_6692 = "_-b1f"
 */
