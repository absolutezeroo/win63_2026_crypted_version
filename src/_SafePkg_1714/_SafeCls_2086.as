package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2086 implements IMessageParser
   {
      
      private var _SafeStr_7615:Boolean = false;
      
      private var _SafeStr_8271:Boolean = false;
      
      private var _SafeStr_7308:int = 0;
      
      public function _SafeCls_2086()
      {
         super();
      }
      
      public function get notEnoughCredits() : Boolean
      {
         return _SafeStr_7615;
      }
      
      public function get notEnoughActivityPoints() : Boolean
      {
         return _SafeStr_8271;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_7308;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7615 = false;
         _SafeStr_8271 = false;
         _SafeStr_7308 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7615 = param1.readBoolean();
         _SafeStr_8271 = param1.readBoolean();
         if(param1.bytesAvailable)
         {
            _SafeStr_7308 = param1.readInteger();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2086 = "_-T1D"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_7615 = "_-2Q"
 * @identifier _SafeStr_8271 = "_-J1i"
 */
