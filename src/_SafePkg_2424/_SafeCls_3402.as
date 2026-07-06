package _SafePkg_2424
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3402 implements IMessageComposer
   {
      
      private var _SafeStr_4924:int;
      
      public function _SafeCls_3402(param1:int)
      {
         super();
         _SafeStr_4924 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4924];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3402 = "_-M28"
 * @identifier _SafePkg_2424 = "_-JN"
 * @identifier _SafeStr_4924 = "_-B2v"
 */
