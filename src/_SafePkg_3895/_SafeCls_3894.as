package _SafePkg_3895
{
   import _SafePkg_2678._SafeCls_3375;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3894 implements IMessageParser
   {
      
      private var _SafeStr_6117:Vector.<_SafeCls_3375>;
      
      public function _SafeCls_3894()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _SafeStr_6117 = new Vector.<_SafeCls_3375>();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6117.push(new _SafeCls_3375(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get giftOptions() : Vector.<_SafeCls_3375>
      {
         return _SafeStr_6117;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3375 = "_-y1d"
 * @identifier _SafeCls_3894 = "_-rr"
 * @identifier _SafePkg_2678 = "_-91c"
 * @identifier _SafePkg_3895 = "_-O1d"
 * @identifier _SafeStr_6117 = "_-82f"
 */
