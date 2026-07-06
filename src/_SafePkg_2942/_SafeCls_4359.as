package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4359 implements IMessageParser
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_8144:int;
      
      private var _SafeStr_7755:String;
      
      private var _SafeStr_7965:int;
      
      private var _SafeStr_8163:Boolean;
      
      private var _SafeStr_7709:Boolean;
      
      public function _SafeCls_4359()
      {
         super();
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get guildId() : int
      {
         return _SafeStr_8144;
      }
      
      public function get guildName() : String
      {
         return _SafeStr_7755;
      }
      
      public function get guildHomeRoomId() : int
      {
         return _SafeStr_7965;
      }
      
      public function get userIsMember() : Boolean
      {
         return _SafeStr_8163;
      }
      
      public function get guildHasReadableForum() : Boolean
      {
         return _SafeStr_7709;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4841 = -1;
         _SafeStr_8144 = -1;
         _SafeStr_7755 = "";
         _SafeStr_7965 = -1;
         _SafeStr_8163 = false;
         _SafeStr_7709 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4841 = param1.readInteger();
         _SafeStr_8144 = param1.readInteger();
         _SafeStr_7755 = param1.readString();
         _SafeStr_7965 = param1.readInteger();
         _SafeStr_8163 = param1.readBoolean();
         _SafeStr_7709 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4359 = "_-51H"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_7709 = "_-ZA"
 * @identifier _SafeStr_7755 = "_-51p"
 * @identifier _SafeStr_7965 = "_-B2B"
 * @identifier _SafeStr_8144 = "_-HP"
 * @identifier _SafeStr_8163 = "_-o1v"
 */
