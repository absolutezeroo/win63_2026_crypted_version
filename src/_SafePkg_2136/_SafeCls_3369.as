package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3369 implements IMessageComposer
   {
      
      private var _SafeStr_6226:int;
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      public function _SafeCls_3369(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_6226 = param1;
         _SafeStr_4555 = param2;
         _SafeStr_4557 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6226,_SafeStr_4555,_SafeStr_4557];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3369 = "_-a1Q"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_6226 = "_-E1N"
 */
