package _SafePkg_3317
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3336 implements IMessageParser
   {
      
      private var _SafeStr_7710:Boolean;
      
      private var _productName:String;
      
      private var _SafeStr_7724:String;
      
      private var _SafeStr_8042:String;
      
      public function _SafeCls_3336()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7710 = param1.readBoolean();
         _productName = param1.readString();
         _SafeStr_7724 = param1.readString();
         _SafeStr_8042 = param1.readString();
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7710 = false;
         _productName = null;
         _SafeStr_7724 = null;
         _SafeStr_8042 = null;
         return true;
      }
      
      public function get doorOpened() : Boolean
      {
         return _SafeStr_7710;
      }
      
      public function get productName() : String
      {
         return _productName;
      }
      
      public function get customImage() : String
      {
         return _SafeStr_7724;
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
 * @identifier _SafeCls_3336 = "_-32a"
 * @identifier _SafePkg_3317 = "_-N2E"
 * @identifier _SafeStr_7710 = "_-Uy"
 * @identifier _SafeStr_7724 = "_-620"
 * @identifier _SafeStr_8042 = "_-W2G"
 */
