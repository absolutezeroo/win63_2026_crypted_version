package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3815 implements IMessageComposer
   {
      
      private var _SafeStr_7108:int;
      
      private var _SafeStr_5184:String;
      
      public function _SafeCls_3815(param1:int, param2:String)
      {
         super();
         _SafeStr_7108 = param1;
         _SafeStr_5184 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7108,_SafeStr_5184];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3815 = "_-Q2q"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_5184 = "_-KX"
 * @identifier _SafeStr_7108 = "_-Q9"
 */
