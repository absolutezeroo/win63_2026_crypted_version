package _SafePkg_2992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3213 implements IMessageParser
   {
      
      private var _SafeStr_5990:Vector.<_SafeCls_2991>;
      
      public function _SafeCls_3213()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5990 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_5990 = new Vector.<_SafeCls_2991>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5990.push(new _SafeCls_2991(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get tasks() : Vector.<_SafeCls_2991>
      {
         return _SafeStr_5990;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2991 = "_-Eb"
 * @identifier _SafeCls_3213 = "_-81r"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_5990 = "_-4L"
 */
