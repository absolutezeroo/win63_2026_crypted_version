package _SafePkg_2424
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2967 implements IMessageComposer
   {
      
      private var _typeCode:int = 0;
      
      public function _SafeCls_2967(param1:int)
      {
         super();
         _typeCode = param1;
      }
      
      public function dispose() : void
      {
         _typeCode = 0;
      }
      
      public function getMessageArray() : Array
      {
         return [_typeCode];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2967 = "_-Pf"
 * @identifier _SafePkg_2424 = "_-JN"
 */
