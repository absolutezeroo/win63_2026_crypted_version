package _SafePkg_2992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3575 implements IMessageParser
   {
      
      private var _SafeStr_7852:Number;
      
      private var _SafeStr_7854:int;
      
      private var _status:int;
      
      private var _SafeStr_7981:int;
      
      public function _SafeCls_3575()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7852 = 0;
         _SafeStr_7854 = 0;
         _status = 0;
         _SafeStr_7981 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7852 = param1.readLong();
         _SafeStr_7854 = param1.readInteger();
         _status = param1.readByte();
         _SafeStr_7981 = param1.readInteger();
         return true;
      }
      
      public function get taskId() : Number
      {
         return _SafeStr_7852;
      }
      
      public function get repeats() : int
      {
         return _SafeStr_7854;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get secondsLeft() : int
      {
         return _SafeStr_7981;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3575 = "_-n5"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_7852 = "_-M2N"
 * @identifier _SafeStr_7854 = "_-jm"
 * @identifier _SafeStr_7981 = "_-4u"
 */
