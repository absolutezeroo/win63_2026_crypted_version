package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3495 implements IMessageParser
   {
      
      private var _SafeStr_4841:int = 0;
      
      private var _nameValidationStatus:int = 0;
      
      private var _nameValidationInfo:String = null;
      
      public function _SafeCls_3495()
      {
         super();
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get nameValidationStatus() : int
      {
         return _nameValidationStatus;
      }
      
      public function get nameValidationInfo() : String
      {
         return _nameValidationInfo;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4841 = 0;
         _nameValidationStatus = 0;
         _nameValidationInfo = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4841 = param1.readInteger();
         _nameValidationStatus = param1.readInteger();
         _nameValidationInfo = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3495 = "_-un"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4841 = "_-jU"
 */
