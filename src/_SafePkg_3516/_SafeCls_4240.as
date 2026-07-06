package _SafePkg_3516
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4240 implements IMessageParser
   {
      
      private var _SafeStr_7242:Vector.<_SafeCls_3886> = new Vector.<_SafeCls_3886>(0);
      
      public function _SafeCls_4240()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7242.push(new _SafeCls_3886(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7242 = new Vector.<_SafeCls_3886>(0);
         return true;
      }
      
      public function get ingredients() : Vector.<_SafeCls_3886>
      {
         return _SafeStr_7242;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3886 = "_-12W"
 * @identifier _SafeCls_4240 = "_-c1Y"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_7242 = "_-o1k"
 */
