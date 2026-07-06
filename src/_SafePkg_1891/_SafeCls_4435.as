package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4435 implements IMessageParser
   {
      
      protected var _SafeStr_7339:Array = null;
      
      public function _SafeCls_4435()
      {
         super();
         _SafeStr_7339 = [];
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7339 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7339.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get ignoredUsers() : Array
      {
         return _SafeStr_7339.slice();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4435 = "_-4H"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_7339 = "_-i1k"
 */
