package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3952 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4575:int = 0;
      
      public function _SafeCls_3952(param1:int, param2:int = 0)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_4575 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_4575];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3952 = "_-X2s"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4575 = "_-R1F"
 * @identifier _SafeStr_4841 = "_-jU"
 */
