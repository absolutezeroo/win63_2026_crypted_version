package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3492 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array;
      
      public function _SafeCls_3492(param1:int, param2:Boolean)
      {
         super();
         _SafeStr_4556 = [param1,param2];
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
 * @identifier _SafeCls_3492 = "_-02v"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
