package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4163 implements IMessageParser
   {
      
      private var _SafeStr_8740:Boolean;
      
      private var _SafeStr_8210:int;
      
      private var _SafeStr_7918:String;
      
      private var _SafeStr_9068:Boolean;
      
      private var _SafeStr_8528:int;
      
      private var _SafeStr_9201:int;
      
      private var _SafeStr_8355:int;
      
      public function _SafeCls_4163()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8740 = param1.readBoolean();
         _SafeStr_8528 = param1.readInteger();
         _SafeStr_9068 = _SafeStr_8528 === 0;
         _SafeStr_8210 = param1.readInteger();
         _SafeStr_7918 = param1.readString();
         _SafeStr_9201 = param1.readInteger();
         _SafeStr_8355 = param1.readInteger();
         if(!_SafeStr_8740)
         {
            _SafeStr_8210 = -1;
            _SafeStr_7918 = "";
         }
         return true;
      }
      
      public function get rented() : Boolean
      {
         return _SafeStr_8740;
      }
      
      public function get renterId() : int
      {
         return _SafeStr_8210;
      }
      
      public function get renterName() : String
      {
         return _SafeStr_7918;
      }
      
      public function get canRent() : Boolean
      {
         return _SafeStr_9068;
      }
      
      public function get price() : int
      {
         return _SafeStr_8355;
      }
      
      public function get timeRemaining() : int
      {
         return _SafeStr_9201;
      }
      
      public function get canRentErrorCode() : int
      {
         return _SafeStr_8528;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4163 = "_-P2V"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_7918 = "_-uT"
 * @identifier _SafeStr_8210 = "_-D19"
 * @identifier _SafeStr_8355 = "_-J2l"
 * @identifier _SafeStr_8528 = "_-e1N"
 * @identifier _SafeStr_8740 = "_-f7"
 * @identifier _SafeStr_9068 = "_-e1F"
 * @identifier _SafeStr_9201 = "_-yw"
 */
