package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_1782;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1878 implements IMessageParser
   {
      
      private var _SafeStr_9532:Array;
      
      public function _SafeCls_1878()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         this._SafeStr_9532 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._SafeStr_9532.push(new _SafeCls_1782(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get failures() : Array
      {
         return this._SafeStr_9532;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1782 = "_-VH"
 * @identifier _SafeCls_1878 = "_-32i"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_9532 = "_-L2O"
 */
