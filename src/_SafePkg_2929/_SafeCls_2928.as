package _SafePkg_2929
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2928 implements IMessageComposer
   {
      
      private var _SafeStr_6226:int;
      
      private var _SafeStr_9191:int;
      
      private var _SafeStr_8933:String;
      
      public function _SafeCls_2928(param1:int, param2:int, param3:String)
      {
         super();
         _SafeStr_6226 = param1;
         _SafeStr_9191 = param2;
         _SafeStr_8933 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6226,_SafeStr_9191,_SafeStr_8933];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2928 = "_-V1i"
 * @identifier _SafePkg_2929 = "_-Cd"
 * @identifier _SafeStr_6226 = "_-E1N"
 * @identifier _SafeStr_8933 = "_-51e"
 * @identifier _SafeStr_9191 = "_-32w"
 */
