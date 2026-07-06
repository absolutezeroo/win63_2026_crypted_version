package _SafePkg_2524
{
   import _SafePkg_1735._SafeCls_4399;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2708 implements IMessageParser
   {
      
      private var _SafeStr_4915:_SafeCls_4399;
      
      private var _SafeStr_8897:_SafeCls_4399;
      
      public function _SafeCls_2708()
      {
         super();
      }
      
      public function get resultData() : _SafeCls_4399
      {
         return _SafeStr_4915;
      }
      
      public function get otherResultData() : _SafeCls_4399
      {
         return _SafeStr_8897;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      private function parseResultData(param1:IMessageDataWrapper) : _SafeCls_4399
      {
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         var _loc4_:String = param1.readString();
         var _loc7_:int = param1.readInteger();
         var _loc6_:String = param1.readString();
         var _loc5_:int = param1.readInteger();
         var _loc8_:Boolean = param1.readBoolean();
         return new _SafeCls_4399(_loc2_,_loc3_,_loc4_,_loc7_,_loc6_,_loc5_,_loc8_);
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4915 = parseResultData(param1);
         _SafeStr_8897 = parseResultData(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2708 = "_-xS"
 * @identifier _SafeCls_4399 = "_-x1j"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_4915 = "_-XN"
 * @identifier _SafeStr_8897 = "_-3P"
 */
