package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3667 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      private var _SafeStr_4615:int;
      
      public function _SafeCls_3667(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_4555 = param2;
         _SafeStr_4557 = param3;
         _SafeStr_4615 = param4;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_4555,_SafeStr_4557,_SafeStr_4615];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3667 = "_-S1E"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4841 = "_-jU"
 */
