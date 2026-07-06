package _SafePkg_3206
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3205 implements IMessageParser
   {
      
      private var _SafeStr_4556:Array;
      
      public function _SafeCls_3205()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param1.readString();
            _loc2_ = param1.readInteger();
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _SafeStr_4556.push(new _SafeCls_3873(_loc6_,param1));
               _loc3_++;
            }
            _loc5_++;
         }
         return true;
      }
      
      public function get data() : Array
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3205 = "_-M1Q"
 * @identifier _SafeCls_3873 = "_-l1V"
 * @identifier _SafePkg_3206 = "_-A27"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
