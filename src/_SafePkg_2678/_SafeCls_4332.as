package _SafePkg_2678
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4332
   {
      
      private var _productCode:String;
      
      private var _localizationKey:String;
      
      public function _SafeCls_4332(param1:IMessageDataWrapper)
      {
         super();
         _productCode = param1.readString();
         _localizationKey = param1.readString();
         if(_localizationKey == "")
         {
            _localizationKey = null;
         }
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get localizationKey() : String
      {
         return _localizationKey;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4332 = "_-O1K"
 * @identifier _SafePkg_2678 = "_-91c"
 */
