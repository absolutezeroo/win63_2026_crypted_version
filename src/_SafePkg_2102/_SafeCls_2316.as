package _SafePkg_2102
{
   import _SafePkg_2184._SafeCls_2646;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2316 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2316(param1:Function)
      {
         super(param1,_SafeCls_2646);
      }
      
      public function get id() : int
      {
         return (_SafeStr_4545 as _SafeCls_2646).id;
      }
      
      public function get figure() : String
      {
         return (_SafeStr_4545 as _SafeCls_2646).figure;
      }
      
      public function get sex() : String
      {
         return (_SafeStr_4545 as _SafeCls_2646).sex;
      }
      
      public function get customInfo() : String
      {
         return (_SafeStr_4545 as _SafeCls_2646).customInfo;
      }
      
      public function get achievementScore() : int
      {
         return (_SafeStr_4545 as _SafeCls_2646).achievementScore;
      }
      
      public function get badgesRank() : int
      {
         return (_SafeStr_4545 as _SafeCls_2646).badgesRank;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2316 = "_-92"
 * @identifier _SafeCls_2646 = "_-B1m"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
