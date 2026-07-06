package _SafePkg_1749
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2071 implements IMessageComposer
   {
      
      private var _offerId:int;
      
      public function _SafeCls_2071(param1:int)
      {
         super();
         _offerId = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_offerId];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2071 = "_-xK"
 * @identifier _SafePkg_1749 = "_-I1r"
 */
