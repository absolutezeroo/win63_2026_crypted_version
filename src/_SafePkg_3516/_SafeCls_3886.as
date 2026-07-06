package _SafePkg_3516
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3886
   {
      
      private var _count:int;
      
      private var _SafeStr_8042:String;
      
      public function _SafeCls_3886(param1:IMessageDataWrapper)
      {
         super();
         _count = param1.readInteger();
         _SafeStr_8042 = param1.readString();
      }
      
      public function get count() : int
      {
         return _count;
      }
      
      public function get furnitureClassName() : String
      {
         return _SafeStr_8042;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3886 = "_-12W"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_8042 = "_-W2G"
 */
