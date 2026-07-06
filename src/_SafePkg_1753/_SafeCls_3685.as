package _SafePkg_1753
{
   import _SafePkg_1992._SafeCls_1991;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3685 implements _SafeCls_1991
   {
      
      private var _SafeStr_9172:String;
      
      private var _SafeStr_10123:int;
      
      private var _SafeStr_9029:String;
      
      public function _SafeCls_3685(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9172 = param1.readString();
         _SafeStr_10123 = param1.readInteger();
         _SafeStr_9029 = param1.readString();
      }
      
      public function get name() : String
      {
         return _SafeStr_9172;
      }
      
      public function get id() : int
      {
         return _SafeStr_10123;
      }
      
      public function get consequence() : String
      {
         return _SafeStr_9029;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1991 = "_-5n"
 * @identifier _SafeCls_3685 = "_-g5"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_9029 = "_-yi"
 * @identifier _SafeStr_9172 = "_-71r"
 * @identifier _SafeStr_10123 = "_-8v"
 */
