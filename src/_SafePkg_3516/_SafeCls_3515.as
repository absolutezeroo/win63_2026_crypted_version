package _SafePkg_3516
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3515
   {
      
      private var _recipeCode:String;
      
      private var _productCode:String;
      
      private var _SafeStr_8042:String;
      
      public function _SafeCls_3515(param1:IMessageDataWrapper)
      {
         super();
         _recipeCode = param1.readString();
         _productCode = param1.readString();
         _SafeStr_8042 = param1.readString();
      }
      
      public function get recipeCode() : String
      {
         return _recipeCode;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get furnitureClassName() : String
      {
         return _SafeStr_8042;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3515 = "_-L2f"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_8042 = "_-W2G"
 */
