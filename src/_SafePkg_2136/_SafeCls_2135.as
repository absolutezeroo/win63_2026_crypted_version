package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2135 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_8829:int;
      
      private var _SafeStr_8549:String;
      
      private var _SafeStr_4555:int = 0;
      
      private var _SafeStr_4557:int = 0;
      
      private var _SafeStr_5422:int = 0;
      
      public function _SafeCls_2135(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_8829 = param2;
         _SafeStr_8549 = param3;
         _SafeStr_4555 = param4;
         _SafeStr_4557 = param5;
         _SafeStr_5422 = param6;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         switch(_SafeStr_8829 - 10)
         {
            case 0:
               return [_SafeStr_4841 + " " + _SafeStr_4555 + " " + _SafeStr_4557 + " " + _SafeStr_5422];
            case 10:
               return [_SafeStr_4841 + " " + _SafeStr_8549];
            default:
               return [];
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2135 = "_-e1"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5422 = "_-Y1J"
 * @identifier _SafeStr_8549 = "_-B2F"
 * @identifier _SafeStr_8829 = "_-r1z"
 */
