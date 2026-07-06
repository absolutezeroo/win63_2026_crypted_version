package _SafePkg_1733
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1915 implements IMessageComposer
   {
      
      private var _SafeStr_6554:Array = [];
      
      public function _SafeCls_1915(param1:String, param2:String)
      {
         super();
         _SafeStr_6554.push(param1);
         _SafeStr_6554.push(param2);
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_6554;
      }
      
      public function dispose() : void
      {
         _SafeStr_6554 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1915 = "_-R1d"
 * @identifier _SafePkg_1733 = "_-sI"
 * @identifier _SafeStr_6554 = "_-t1V"
 */
