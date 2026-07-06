package _SafePkg_2538
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4476
   {
      
      private var _SafeStr_9400:int;
      
      private var _SafeStr_9455:String;
      
      private var _SafeStr_4689:String;
      
      private var _SafeStr_10170:int;
      
      private var _SafeStr_9048:Number;
      
      public function _SafeCls_4476(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9400 = param1.readInteger();
         _SafeStr_9455 = param1.readString();
         _SafeStr_4689 = param1.readString();
         _SafeStr_10170 = param1.readInteger();
         _SafeStr_9048 = param1.readLong();
      }
      
      public function get errorId() : int
      {
         return _SafeStr_9400;
      }
      
      public function get errorName() : String
      {
         return _SafeStr_9455;
      }
      
      public function get category() : String
      {
         return _SafeStr_4689;
      }
      
      public function get throwCount() : int
      {
         return _SafeStr_10170;
      }
      
      public function get msSinceLastOccurrence() : Number
      {
         return _SafeStr_9048;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4476 = "_-Qa"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_9048 = "_-V20"
 * @identifier _SafeStr_9400 = "_-82y"
 * @identifier _SafeStr_9455 = "_-H1T"
 * @identifier _SafeStr_10170 = "_-Y1d"
 */
