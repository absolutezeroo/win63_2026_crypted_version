package _SafePkg_2975
{
   import _SafePkg_2475._SafeCls_2474;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3879 implements IMessageParser
   {
      
      private var _SafeStr_5175:Array;
      
      public function _SafeCls_3879()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5175 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_2474 = null;
         _SafeStr_5175 = [];
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new _SafeCls_2474();
            _loc2_.type = param1.readInteger();
            _loc2_.subType = param1.readInteger();
            _loc2_.duration = param1.readInteger();
            _loc2_.inactiveEffectsInInventory = param1.readInteger();
            _loc2_.secondsLeftIfActive = param1.readInteger();
            _loc2_.isPermanent = param1.readBoolean();
            _SafeStr_5175.push(_loc2_);
            _loc4_++;
         }
         return true;
      }
      
      public function get effects() : Array
      {
         return _SafeStr_5175;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2474 = "_-tE"
 * @identifier _SafeCls_3879 = "_-T2W"
 * @identifier _SafePkg_2475 = "_-i16"
 * @identifier _SafePkg_2975 = "_-F1t"
 * @identifier _SafeStr_5175 = "_-Z4"
 */
