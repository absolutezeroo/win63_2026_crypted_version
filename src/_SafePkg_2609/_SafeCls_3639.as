package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3639 implements IMessageComposer
   {
      
      private var _SafeStr_7108:int;
      
      private var _SafeStr_5184:String;
      
      private var _SafeStr_5626:String;
      
      private var _SafeStr_5209:String;
      
      public function _SafeCls_3639(param1:int, param2:String, param3:String, param4:String)
      {
         super();
         _SafeStr_7108 = param1;
         _SafeStr_5184 = param2;
         _SafeStr_5626 = param4;
         _SafeStr_5209 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7108,_SafeStr_5184,_SafeStr_5209,_SafeStr_5626];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3639 = "_-Vz"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_5184 = "_-KX"
 * @identifier _SafeStr_5209 = "_-OM"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_7108 = "_-Q9"
 */
