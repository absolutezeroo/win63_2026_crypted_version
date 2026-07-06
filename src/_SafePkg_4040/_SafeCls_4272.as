package _SafePkg_4040
{
   import _SafePkg_1716._SafeCls_2311;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4272 implements IMessageParser
   {
      
      private var _SafeStr_7618:int;
      
      private var _SafeStr_4946:Array = [];
      
      private var _SafeStr_7776:int;
      
      private var _SafeStr_8056:Boolean;
      
      public function _SafeCls_4272()
      {
         super();
      }
      
      public function get gameTypeId() : int
      {
         return _SafeStr_7618;
      }
      
      public function get products() : Array
      {
         return _SafeStr_4946;
      }
      
      public function get minutesUntilNextWeek() : int
      {
         return _SafeStr_7776;
      }
      
      public function get rewardingOn() : Boolean
      {
         return _SafeStr_8056;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7618 = -1;
         _SafeStr_4946 = [];
         _SafeStr_7776 = 0;
         _SafeStr_8056 = true;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _SafeStr_7618 = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_4946.push(new _SafeCls_2311(param1));
            _loc2_++;
         }
         _SafeStr_7776 = param1.readInteger();
         _SafeStr_8056 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2311 = "_-9x"
 * @identifier _SafeCls_4272 = "_-D1H"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4946 = "_-f1H"
 * @identifier _SafeStr_7618 = "_-Cv"
 * @identifier _SafeStr_7776 = "_-31d"
 * @identifier _SafeStr_8056 = "_-TU"
 */
