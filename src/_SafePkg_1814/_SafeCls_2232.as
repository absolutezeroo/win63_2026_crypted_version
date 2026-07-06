package _SafePkg_1814
{
   import _SafePkg_1845._SafeCls_3309;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2232 implements IMessageParser
   {
      
      private var _SafeStr_8415:Vector.<_SafeCls_3309>;
      
      public function _SafeCls_2232()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8415 = new Vector.<_SafeCls_3309>(0);
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8415.push(new _SafeCls_3309(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get topLevelContexts() : Vector.<_SafeCls_3309>
      {
         return _SafeStr_8415;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2232 = "_-E1Q"
 * @identifier _SafeCls_3309 = "_-ci"
 * @identifier _SafePkg_1814 = "_-N2n"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafeStr_8415 = "_-D"
 */
