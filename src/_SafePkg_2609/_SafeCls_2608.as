package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2608 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array;
      
      public function _SafeCls_2608(param1:Boolean, param2:String, param3:Boolean)
      {
         super();
         _SafeStr_4556 = [param1,param2,param3];
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2608 = "_-S2c"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
