package _SafePkg_2623
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2622 implements IMessageParser
   {
      
      private var _SafeStr_6948:Boolean;
      
      private var _SafeStr_5633:Vector.<_SafeCls_2628>;
      
      private var _SafeStr_8171:Boolean;
      
      public function _SafeCls_2622()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6948 = false;
         _SafeStr_5633 = null;
         _SafeStr_8171 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6948 = param1.readBoolean();
         _SafeStr_5633 = new Vector.<_SafeCls_2628>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5633.push(new _SafeCls_2628(param1));
            _loc3_++;
         }
         _SafeStr_8171 = param1.readBoolean();
         return true;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_6948;
      }
      
      public function get tracks() : Vector.<_SafeCls_2628>
      {
         return _SafeStr_5633;
      }
      
      public function get reload() : Boolean
      {
         return _SafeStr_8171;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2622 = "_-le"
 * @identifier _SafeCls_2628 = "_-A1g"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_5633 = "_-T2o"
 * @identifier _SafeStr_6948 = "_-Si"
 * @identifier _SafeStr_8171 = "_-J2R"
 */
