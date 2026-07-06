package _SafePkg_1712
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1900 implements IMessageComposer
   {
      
      private var _SafeStr_6727:String;
      
      private var _SafeStr_8896:String;
      
      private var _SafeStr_8428:String;
      
      public function _SafeCls_1900(param1:String, param2:String, param3:String)
      {
         super();
         _SafeStr_6727 = param1;
         _SafeStr_8896 = param2;
         _SafeStr_8428 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6727,_SafeStr_8896,_SafeStr_8428];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1900 = "_-ix"
 * @identifier _SafePkg_1712 = "_-kO"
 * @identifier _SafeStr_6727 = "_-K2I"
 * @identifier _SafeStr_8428 = "_-Ta"
 * @identifier _SafeStr_8896 = "_-E1V"
 */
