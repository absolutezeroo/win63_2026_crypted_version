package _SafePkg_1712
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1711 implements IMessageComposer
   {
      
      private var _username:String;
      
      private var _SafeStr_7762:String;
      
      private var _SafeStr_5971:int;
      
      public function _SafeCls_1711(param1:String, param2:String, param3:int)
      {
         super();
         _username = param1;
         _SafeStr_7762 = param2;
         _SafeStr_5971 = param3;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1711 = "_-P1n"
 * @identifier _SafePkg_1712 = "_-kO"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7762 = "_-J1P"
 */
