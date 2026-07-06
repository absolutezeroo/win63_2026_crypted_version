package _SafePkg_1872
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2673 implements IMessageComposer
   {
      
      private var _searchString:String;
      
      public function _SafeCls_2673(param1:String)
      {
         super();
         _searchString = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_searchString];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2673 = "_-G2J"
 * @identifier _SafePkg_1872 = "_-65"
 */
