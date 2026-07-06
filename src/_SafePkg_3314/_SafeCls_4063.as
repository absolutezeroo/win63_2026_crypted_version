package _SafePkg_3314
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4063 implements IMessageParser
   {
      
      private var _SafeStr_7847:int;
      
      private var _goalCode:String;
      
      private var _SafeStr_6204:int;
      
      private var _SafeStr_8998:int;
      
      public function _SafeCls_4063()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7847 = param1.readInteger();
         _goalCode = param1.readString();
         _SafeStr_6204 = param1.readInteger();
         _SafeStr_8998 = param1.readInteger();
         return true;
      }
      
      public function get goalId() : int
      {
         return _SafeStr_7847;
      }
      
      public function get goalCode() : String
      {
         return _goalCode;
      }
      
      public function get isVotingAllowedForUser() : Boolean
      {
         return _SafeStr_6204 == 0;
      }
      
      public function get votesRemaining() : int
      {
         return _SafeStr_8998;
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4063 = "_-V1K"
 * @identifier _SafePkg_3314 = "_-y1m"
 * @identifier _SafeStr_6204 = "_-XO"
 * @identifier _SafeStr_7847 = "_-Dh"
 * @identifier _SafeStr_8998 = "_-41I"
 */
