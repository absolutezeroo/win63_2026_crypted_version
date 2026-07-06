package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_2033;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1947 implements IMessageParser
   {
      
      private var _SafeStr_9322:int;
      
      private var _SafeStr_8940:Array;
      
      public function _SafeCls_1947()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         this._SafeStr_8940 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         this._SafeStr_9322 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _SafeCls_51.log("Received friend requests: " + _SafeStr_9322 + ", " + _loc2_);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._SafeStr_8940.push(new _SafeCls_2033(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get totalReqCount() : int
      {
         return this._SafeStr_9322;
      }
      
      public function get reqs() : Array
      {
         return this._SafeStr_8940;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1947 = "_-z1K"
 * @identifier _SafeCls_2033 = "_-S2o"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_8940 = "_-NU"
 * @identifier _SafeStr_9322 = "_-I26"
 */
