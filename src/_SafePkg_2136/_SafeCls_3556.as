package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3556 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_9724:String;
      
      public function _SafeCls_3556(param1:int, param2:String, param3:String = "")
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_4645 = param2;
         _SafeStr_9724 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_4645,_SafeStr_9724];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3556 = "_-v1b"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_9724 = "_-Z14"
 */
