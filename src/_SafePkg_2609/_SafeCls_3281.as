package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3281 implements IMessageComposer
   {
      
      private var _SafeStr_6628:int;
      
      private var _SafeStr_6701:int;
      
      private var _SafeStr_6829:int;
      
      private var _SafeStr_6793:int;
      
      public function _SafeCls_3281(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         _SafeStr_6628 = param1;
         _SafeStr_6701 = param2;
         _SafeStr_6829 = param3;
         _SafeStr_6793 = param4;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6628,_SafeStr_6701,_SafeStr_6829,_SafeStr_6793];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3281 = "_-J2q"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_6701 = "_-H16"
 * @identifier _SafeStr_6793 = "_-22l"
 * @identifier _SafeStr_6829 = "_-e1Y"
 */
