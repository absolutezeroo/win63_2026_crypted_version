package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3266
   {
      
      private var _SafeStr_9211:int;
      
      private var _SafeStr_9278:int;
      
      private var _SafeStr_8801:int;
      
      private var _SafeStr_10007:String;
      
      private var _SafeStr_9603:String;
      
      public function _SafeCls_3266(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9211 = param1.readInteger();
         _SafeStr_9278 = param1.readInteger();
         _SafeStr_8801 = param1.readInteger();
         _SafeStr_10007 = param1.readString();
         _SafeStr_9603 = param1.readString();
      }
      
      public function get relationshipStatusType() : int
      {
         return _SafeStr_9211;
      }
      
      public function get friendCount() : int
      {
         return _SafeStr_9278;
      }
      
      public function get randomFriendId() : int
      {
         return _SafeStr_8801;
      }
      
      public function get randomFriendName() : String
      {
         return _SafeStr_10007;
      }
      
      public function get randomFriendFigure() : String
      {
         return _SafeStr_9603;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3266 = "_-U1N"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_8801 = "_-k1m"
 * @identifier _SafeStr_9211 = "_-a1n"
 * @identifier _SafeStr_9278 = "_-qh"
 * @identifier _SafeStr_9603 = "_-W1E"
 * @identifier _SafeStr_10007 = "_-F1v"
 */
