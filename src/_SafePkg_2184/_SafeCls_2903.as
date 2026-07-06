package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2903 implements IMessageParser
   {
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_9280:int;
      
      private var _status:int;
      
      private var _habboGroupName:String;
      
      public function _SafeCls_2903()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7722 = param1.readInteger();
         _SafeStr_9280 = param1.readInteger();
         _status = param1.readInteger();
         _habboGroupName = param1.readString();
         return true;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get habboGroupId() : int
      {
         return _SafeStr_9280;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get habboGroupName() : String
      {
         return _habboGroupName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2903 = "_-M19"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_9280 = "_-k1T"
 */
