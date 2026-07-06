package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4059 implements IMessageParser
   {
      
      protected var _SafeStr_7249:Array = null;
      
      public function _SafeCls_4059()
      {
         super();
         _SafeStr_7249 = [];
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7249 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7249.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get blockedUsers() : Array
      {
         return _SafeStr_7249.slice();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4059 = "_-DT"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_7249 = "_-Z2H"
 */
