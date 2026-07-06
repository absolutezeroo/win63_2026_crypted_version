package _SafePkg_4082
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4183 implements IMessageParser
   {
      
      private var _SafeStr_6299:Array;
      
      private var _SafeStr_9085:_SafeCls_4498;
      
      public function _SafeCls_4183()
      {
         super();
         _SafeStr_9085 = new _SafeCls_4498();
         _SafeStr_6299 = [];
      }
      
      public function get collections() : Array
      {
         return _SafeStr_6299;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6299 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6299 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6299.push(_SafeStr_9085.parse(param1));
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4183 = "_-b1g"
 * @identifier _SafeCls_4498 = "_-92b"
 * @identifier _SafePkg_4082 = "_-oy"
 * @identifier _SafeStr_6299 = "_-d2"
 * @identifier _SafeStr_9085 = "_-t16"
 */
