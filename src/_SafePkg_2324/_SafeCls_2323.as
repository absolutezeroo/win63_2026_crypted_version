package _SafePkg_2324
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2323 implements IMessageComposer
   {
      
      private var _SafeStr_8814:int = 0;
      
      public function _SafeCls_2323(param1:int)
      {
         super();
         _SafeStr_8814 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_8814);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2323 = "_-bw"
 * @identifier _SafePkg_2324 = "_-C1e"
 * @identifier _SafeStr_8814 = "_-e1d"
 */
