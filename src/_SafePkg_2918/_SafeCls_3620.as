package _SafePkg_2918
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3620 implements IMessageParser
   {
      
      private var _SafeStr_5075:Array;
      
      public function _SafeCls_3620()
      {
         super();
      }
      
      public function get badWords() : Array
      {
         return _SafeStr_5075;
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_5075 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5075.push(param1.readString());
            _loc3_++;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3620 = "_-4Y"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_5075 = "_-h1B"
 */
