package _SafePkg_4181
{
   import _SafePkg_2813._SafeCls_4357;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4180 implements IMessageParser
   {
      
      private var _SafeStr_5498:Array;
      
      public function _SafeCls_4180()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5498 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5498.push(new _SafeCls_4357(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get hotLooks() : Array
      {
         return _SafeStr_5498;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4180 = "_-V1P"
 * @identifier _SafeCls_4357 = "_-a2f"
 * @identifier _SafePkg_2813 = "_-02V"
 * @identifier _SafePkg_4181 = "_-N1K"
 * @identifier _SafeStr_5498 = "_-12a"
 */
