package _SafePkg_2424
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3276 implements IMessageComposer
   {
      
      private var _style:int;
      
      public function _SafeCls_3276(param1:int)
      {
         super();
         _style = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_style];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3276 = "_-F1z"
 * @identifier _SafePkg_2424 = "_-JN"
 */
