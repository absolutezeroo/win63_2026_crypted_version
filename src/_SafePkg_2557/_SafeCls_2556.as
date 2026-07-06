package _SafePkg_2557
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2556 implements IMessageComposer
   {
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_6722:int = 0;
      
      private var _SafeStr_9258:String;
      
      public function _SafeCls_2556(param1:int, param2:String, param3:int = 0)
      {
         super();
         _SafeStr_5971 = param1;
         _SafeStr_6722 = param3;
         _SafeStr_9258 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_5971,_SafeStr_6722,_SafeStr_9258];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2556 = "_-q11"
 * @identifier _SafePkg_2557 = "_-zx"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_9258 = "_-Z5"
 */
