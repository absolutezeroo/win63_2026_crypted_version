package _SafePkg_2064
{
   import _SafePkg_2008._SafeCls_3333;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3658 implements IMessageParser
   {
      
      private var _SafeStr_7247:Array;
      
      public function _SafeCls_3658()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _SafeStr_7247 = [];
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_7247.push(new _SafeCls_3333(param1));
            _loc2_++;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7247 = null;
         return true;
      }
      
      public function get eventCategories() : Array
      {
         return _SafeStr_7247;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3333 = "_-G2F"
 * @identifier _SafeCls_3658 = "_-11w"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_7247 = "_-M1l"
 */
