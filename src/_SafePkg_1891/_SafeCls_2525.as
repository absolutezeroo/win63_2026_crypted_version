package _SafePkg_1891
{
   import _SafePkg_1731._SafeCls_3623;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2525 implements IMessageParser
   {
      
      private var _SafeStr_7036:Array = [];
      
      public function _SafeCls_2525()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7036 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7036.push(new _SafeCls_3623(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get guilds() : Array
      {
         return _SafeStr_7036;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2525 = "_-F2V"
 * @identifier _SafeCls_3623 = "_-Q17"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_7036 = "_-zN"
 */
