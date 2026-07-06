package _SafePkg_3206
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4369 implements IMessageParser
   {
      
      private var _SafeStr_5053:int;
      
      private var _badgeCode:String;
      
      private var _SafeStr_4788:int;
      
      private var _SafeStr_7592:int;
      
      public function _SafeCls_4369()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5053 = 0;
         _badgeCode = "";
         _SafeStr_4788 = 0;
         _SafeStr_7592 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5053 = param1.readInteger();
         _badgeCode = param1.readString();
         _SafeStr_4788 = param1.readInteger();
         _SafeStr_7592 = param1.readInteger();
         return true;
      }
      
      public function get badgeId() : int
      {
         return _SafeStr_5053;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get ownerCount() : int
      {
         return _SafeStr_4788;
      }
      
      public function get badgeRarityId() : int
      {
         return _SafeStr_7592;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4369 = "_-D5"
 * @identifier _SafePkg_3206 = "_-A27"
 * @identifier _SafeStr_4788 = "_-G2t"
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_7592 = "_-tc"
 */
