package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3249 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_9619:String;
      
      public function _SafeCls_3249(param1:int, param2:String)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_9619 = param2;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_9619];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3249 = "_-Gg"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_9619 = "_-cq"
 */
