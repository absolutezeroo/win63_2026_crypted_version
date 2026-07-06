package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3106
   {
      
      private var _SafeStr_4872:int;
      
      private var _fileName:String;
      
      private var _maskFileName:String;
      
      public function _SafeCls_3106(param1:IMessageDataWrapper = null)
      {
         super();
         _SafeStr_4872 = param1.readInteger();
         _fileName = param1.readString();
         _maskFileName = param1.readString();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get fileName() : String
      {
         return _fileName;
      }
      
      public function get maskFileName() : String
      {
         return _maskFileName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3106 = "_-t6"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4872 = "_-fR"
 */
