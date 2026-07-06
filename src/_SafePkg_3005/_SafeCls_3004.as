package _SafePkg_3005
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3004 implements IMessageComposer
   {
      
      private var _SafeStr_7659:String;
      
      private var _SafeStr_9766:String;
      
      public function _SafeCls_3004(param1:String, param2:String)
      {
         super();
         _SafeStr_7659 = param1;
         _SafeStr_9766 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7659,_SafeStr_9766];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3004 = "_-Q2A"
 * @identifier _SafePkg_3005 = "_-02s"
 * @identifier _SafeStr_7659 = "_-Ek"
 * @identifier _SafeStr_9766 = "_-2s"
 */
