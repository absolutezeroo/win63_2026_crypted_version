package _SafePkg_3082
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3398 implements IMessageComposer
   {
      
      private var _SafeStr_4778:int;
      
      public function _SafeCls_3398(param1:int)
      {
         super();
         _SafeStr_4778 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_4778);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3398 = "_-F1j"
 * @identifier _SafePkg_3082 = "_-JO"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
