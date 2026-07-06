package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2951 implements IMessageComposer
   {
      
      private var _SafeStr_6628:int;
      
      private var _name:String;
      
      public function _SafeCls_2951(param1:int, param2:String)
      {
         super();
         _SafeStr_6628 = param1;
         _name = param2;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6628,_name];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2951 = "_-62t"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_6628 = "_-fh"
 */
