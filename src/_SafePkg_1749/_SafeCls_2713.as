package _SafePkg_1749
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2713 implements IMessageComposer
   {
      
      private var _productCode:String;
      
      public function _SafeCls_2713(param1:String)
      {
         super();
         _productCode = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_productCode];
      }
      
      public function dispose() : void
      {
         _productCode = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2713 = "_-c1c"
 * @identifier _SafePkg_1749 = "_-I1r"
 */
