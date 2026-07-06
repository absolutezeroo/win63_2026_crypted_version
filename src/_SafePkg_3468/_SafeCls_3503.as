package _SafePkg_3468
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3503 implements IMessageParser
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_3503()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_4556.push(new _SafeCls_3776(param1.readByte(),param1.readByte(),param1.readInteger(),param1.readString()));
            _loc3_++;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = [];
         return true;
      }
      
      public function get data() : Array
      {
         return _SafeStr_4556;
      }
      
      public function set data(param1:Array) : void
      {
         _SafeStr_4556 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3503 = "_-c1z"
 * @identifier _SafeCls_3776 = "_-U19"
 * @identifier _SafePkg_3468 = "_-E2v"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
