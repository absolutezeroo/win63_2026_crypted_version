package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_3273;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2286 implements IMessageParser
   {
      
      private var _SafeStr_10038:int;
      
      private var _SafeStr_8533:Array;
      
      public function _SafeCls_2286()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         this._SafeStr_10038 = param1.readInteger();
         _SafeStr_8533 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._SafeStr_8533.push(new _SafeCls_3273(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get chatId() : int
      {
         return _SafeStr_10038;
      }
      
      public function get historyFragment() : Array
      {
         return _SafeStr_8533;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2286 = "_-F15"
 * @identifier _SafeCls_3273 = "_-36"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_8533 = "_-fA"
 * @identifier _SafeStr_10038 = "_-A2F"
 */
