package _SafePkg_2929
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3415 implements IMessageComposer
   {
      
      private var _SafeStr_6226:int;
      
      private var _SafeStr_9191:int;
      
      public function _SafeCls_3415(param1:int, param2:int)
      {
         super();
         _SafeStr_6226 = param1;
         _SafeStr_9191 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6226,_SafeStr_9191];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3415 = "_-M1G"
 * @identifier _SafePkg_2929 = "_-Cd"
 * @identifier _SafeStr_6226 = "_-E1N"
 * @identifier _SafeStr_9191 = "_-32w"
 */
