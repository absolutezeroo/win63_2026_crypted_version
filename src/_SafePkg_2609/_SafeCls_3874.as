package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3874 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_8144:int;
      
      public function _SafeCls_3874(param1:int, param2:int)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_8144 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_8144];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3874 = "_-31S"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_8144 = "_-HP"
 */
