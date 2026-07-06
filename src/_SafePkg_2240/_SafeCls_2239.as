package _SafePkg_2240
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2239 implements IMessageComposer
   {
      
      private var _text:String;
      
      private var _SafeStr_7920:int = 0;
      
      private var _SafeStr_8201:int = 0;
      
      public function _SafeCls_2239(param1:String, param2:int = 0, param3:int = -1)
      {
         super();
         _text = param1;
         _SafeStr_8201 = param2;
         _SafeStr_7920 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_text,_SafeStr_8201,_SafeStr_7920];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2239 = "_-vz"
 * @identifier _SafePkg_2240 = "_-Q29"
 * @identifier _SafeStr_7920 = "_-L0"
 * @identifier _SafeStr_8201 = "_-jf"
 */
