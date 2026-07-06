package _SafePkg_2056
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2564 implements IMessageParser
   {
      
      private var _SafeStr_6387:Array;
      
      public function _SafeCls_2564()
      {
         super();
         _SafeStr_6387 = [];
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6387 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_3835 = null;
         _SafeStr_6387 = [];
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new _SafeCls_3835();
            _loc2_._SafeStr_10307 = readSanctionType(param1);
            _loc2_._SafeStr_8395 = param1.readString();
            _loc2_._SafeStr_10227 = param1.readBoolean();
            _loc2_._SafeStr_8444 = param1.readInteger();
            _loc2_._SafeStr_8778 = readSanctionType(param1);
            _SafeStr_6387.push(_loc2_);
            _loc4_++;
         }
         return true;
      }
      
      private function readSanctionType(param1:IMessageDataWrapper) : _SafeCls_3171
      {
         var _loc2_:_SafeCls_3171 = new _SafeCls_3171();
         _loc2_.name = param1.readString();
         _loc2_._SafeStr_8342 = param1.readInteger();
         _loc2_._SafeStr_10366 = param1.readInteger();
         return _loc2_;
      }
      
      public function get sanctions() : Array
      {
         return _SafeStr_6387;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2564 = "_-BO"
 * @identifier _SafeCls_3171 = "_-D2R"
 * @identifier _SafeCls_3835 = "_-Y2"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_6387 = "_-72S"
 * @identifier _SafeStr_8342 = "_-Z2"
 * @identifier _SafeStr_8395 = "_-72l"
 * @identifier _SafeStr_8444 = "_-tA"
 * @identifier _SafeStr_8778 = "_-W2q"
 * @identifier _SafeStr_10227 = "_-41K"
 * @identifier _SafeStr_10307 = "_-Z2r"
 * @identifier _SafeStr_10366 = "_-YY"
 */
