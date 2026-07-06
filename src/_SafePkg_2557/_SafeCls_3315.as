package _SafePkg_2557
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3315 implements IMessageComposer
   {
      
      private var _SafeStr_5626:Array;
      
      public function _SafeCls_3315(param1:String, param2:Boolean)
      {
         super();
         _SafeStr_5626 = [param1,param2];
      }
      
      public function dispose() : void
      {
         _SafeStr_5626 = null;
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_5626;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3315 = "_-QX"
 * @identifier _SafePkg_2557 = "_-zx"
 * @identifier _SafeStr_5626 = "_-oI"
 */
