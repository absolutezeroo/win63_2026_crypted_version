package _SafePkg_2623
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4391
   {
      
      private var _SafeStr_9242:int;
      
      private var _SafeStr_8856:int;
      
      private var _SafeStr_7937:Boolean;
      
      public function _SafeCls_4391(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9242 = param1.readInteger();
         _SafeStr_8856 = param1.readInteger();
         _SafeStr_7937 = param1.readBoolean();
      }
      
      public function get requiredCount() : int
      {
         return _SafeStr_9242;
      }
      
      public function get pointsReward() : int
      {
         return _SafeStr_8856;
      }
      
      public function get premium() : Boolean
      {
         return _SafeStr_7937;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4391 = "_-m1O"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_7937 = "_-a2T"
 * @identifier _SafeStr_8856 = "_-3H"
 * @identifier _SafeStr_9242 = "_-422"
 */
