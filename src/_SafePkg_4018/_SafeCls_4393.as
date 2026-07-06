package _SafePkg_4018
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4393 implements IMessageParser
   {
      
      private var _SafeStr_7565:int = 0;
      
      private var _SafeStr_8180:int = 0;
      
      private var _SafeStr_8334:int = 0;
      
      public function _SafeCls_4393()
      {
         super();
      }
      
      public function getCreditPrice() : int
      {
         return _SafeStr_7565;
      }
      
      public function getDucketPrice() : int
      {
         return _SafeStr_8180;
      }
      
      public function getPublishDucketPrice() : int
      {
         return _SafeStr_8334;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7565 = 0;
         _SafeStr_8180 = 0;
         _SafeStr_8334 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7565 = param1.readInteger();
         _SafeStr_8180 = param1.readInteger();
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_8334 = param1.readInteger();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4393 = "_-v12"
 * @identifier _SafePkg_4018 = "_-Z1r"
 * @identifier _SafeStr_7565 = "_-C29"
 * @identifier _SafeStr_8180 = "_-C22"
 * @identifier _SafeStr_8334 = "_-Kb"
 */
