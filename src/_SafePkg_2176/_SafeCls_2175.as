package _SafePkg_2176
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2175 implements IMessageComposer
   {
      
      private var _SafeStr_4689:String;
      
      private var _SafeStr_4778:String;
      
      private var _action:String;
      
      private var _extraString:String;
      
      private var _SafeStr_9033:int;
      
      public function _SafeCls_2175(param1:String, param2:String, param3:String, param4:String = "", param5:int = 0)
      {
         super();
         _SafeStr_4689 = param1 ? param1 : "";
         _SafeStr_4778 = param2 ? param2 : "";
         _action = param3 ? param3 : "";
         _extraString = param4 ? param4 : "";
         _SafeStr_9033 = param5 ? param5 : 0;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4689,_SafeStr_4778,_action,_extraString,_SafeStr_9033];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_9033 = "_-91C"
 */
