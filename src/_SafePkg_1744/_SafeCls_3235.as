package _SafePkg_1744
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3235 implements IMessageParser
   {
      
      private var _SafeStr_7688:Boolean = false;
      
      private var _SafeStr_8347:Boolean = false;
      
      private var _SafeStr_8164:Boolean = false;
      
      private var _SafeStr_8260:Boolean = false;
      
      public function _SafeCls_3235()
      {
         super();
      }
      
      public function get isHanditemControlBlocked() : Boolean
      {
         return _SafeStr_7688;
      }
      
      public function get chooserDisabled() : Boolean
      {
         return _SafeStr_8347;
      }
      
      public function get freeFurniMovementsEnabled() : Boolean
      {
         return _SafeStr_8164;
      }
      
      public function get invisibleFurni() : Boolean
      {
         return _SafeStr_8260;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7688 = false;
         _SafeStr_8347 = false;
         _SafeStr_8164 = false;
         _SafeStr_8260 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7688 = param1.readBoolean();
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_8347 = param1.readBoolean();
         }
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_8164 = param1.readBoolean();
         }
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_8260 = param1.readBoolean();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3235 = "_-4k"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafeStr_7688 = "_-O1n"
 * @identifier _SafeStr_8164 = "_-R2g"
 * @identifier _SafeStr_8260 = "_-nQ"
 * @identifier _SafeStr_8347 = "_-s8"
 */
