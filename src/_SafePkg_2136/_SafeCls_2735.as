package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2735 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4556:String;
      
      private var _SafeStr_5209:String;
      
      public function _SafeCls_2735(param1:int, param2:String = "", param3:String = "")
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_4556 = param3;
         _SafeStr_5209 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_5209,_SafeStr_4556];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2735 = "_-I1y"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5209 = "_-OM"
 */
