package _SafePkg_2704
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3698 implements IMessageParser
   {
      
      private var _SafeStr_4872:int = -1;
      
      private var _SafeStr_4778:String = "";
      
      private var _headline:String = "";
      
      private var _SafeStr_7556:String = "";
      
      public function _SafeCls_3698()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get headline() : String
      {
         return _headline;
      }
      
      public function get summary() : String
      {
         return _SafeStr_7556;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = -1;
         _SafeStr_4778 = "";
         _SafeStr_7556 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_4778 = param1.readString();
         _headline = param1.readString();
         _SafeStr_7556 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3698 = "_-J2L"
 * @identifier _SafePkg_2704 = "_-92P"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7556 = "_-J1b"
 */
