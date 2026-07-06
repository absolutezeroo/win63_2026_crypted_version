package _SafePkg_4018
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4017 implements IMessageParser
   {
      
      private var _SafeStr_7505:Boolean = false;
      
      private var _SafeStr_8029:int = 0;
      
      private var _SafeStr_8162:String;
      
      public function _SafeCls_4017()
      {
         super();
      }
      
      public function isOk() : Boolean
      {
         return _SafeStr_7505;
      }
      
      public function getSecondsToWait() : int
      {
         return _SafeStr_8029;
      }
      
      public function getExtraDataId() : String
      {
         return _SafeStr_8162;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7505 = false;
         _SafeStr_8029 = 0;
         _SafeStr_8162 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7505 = param1.readBoolean();
         _SafeStr_8029 = param1.readInteger();
         if(_SafeStr_7505 && param1.bytesAvailable)
         {
            _SafeStr_8162 = param1.readString();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4017 = "_-T26"
 * @identifier _SafePkg_4018 = "_-Z1r"
 * @identifier _SafeStr_7505 = "_-c1o"
 * @identifier _SafeStr_8029 = "_-B2c"
 * @identifier _SafeStr_8162 = "_-x1x"
 */
