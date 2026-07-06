package _SafePkg_2726
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2725 implements IMessageParser
   {
      
      private var _SafeStr_7429:Vector.<_SafeCls_3102>;
      
      private var _SafeStr_7048:Vector.<_SafeCls_3102>;
      
      public function _SafeCls_2725()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7429 = null;
         _SafeStr_7048 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         _SafeStr_7429 = new Vector.<_SafeCls_3102>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7429.push(new _SafeCls_3102(param1));
            _loc3_++;
         }
         _SafeStr_7048 = new Vector.<_SafeCls_3102>();
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7048.push(new _SafeCls_3102(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get myItems() : Vector.<_SafeCls_3102>
      {
         return _SafeStr_7429;
      }
      
      public function get theirItems() : Vector.<_SafeCls_3102>
      {
         return _SafeStr_7048;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2725 = "_-1w"
 * @identifier _SafeCls_3102 = "_-A1X"
 * @identifier _SafePkg_2726 = "_-mG"
 * @identifier _SafeStr_7048 = "_-Z2M"
 * @identifier _SafeStr_7429 = "_-O1m"
 */
