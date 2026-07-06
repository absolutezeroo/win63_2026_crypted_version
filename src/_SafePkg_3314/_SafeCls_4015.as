package _SafePkg_3314
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4015 implements IMessageParser
   {
      
      private var _SafeStr_8771:Boolean;
      
      private var _SafeStr_8918:int;
      
      public function _SafeCls_4015()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8771 = param1.readBoolean();
         _SafeStr_8918 = param1.readInteger();
         return true;
      }
      
      public function get isPartOf() : Boolean
      {
         return _SafeStr_8771;
      }
      
      public function get targetId() : int
      {
         return _SafeStr_8918;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4015 = "_-9O"
 * @identifier _SafePkg_3314 = "_-y1m"
 * @identifier _SafeStr_8771 = "_-a2R"
 * @identifier _SafeStr_8918 = "_-x1w"
 */
