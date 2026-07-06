package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4500
   {
      
      private var _SafeStr_9134:int;
      
      private var _startTime:int;
      
      private var _endTime:int;
      
      private var _SafeStr_9037:Boolean;
      
      private var _SafeStr_8355:int;
      
      private var _SafeStr_9981:Boolean;
      
      private var _SafeStr_5296:String;
      
      public function _SafeCls_4500(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9134 = param1.readInteger();
         _startTime = param1.readInteger();
         _endTime = param1.readInteger();
         _SafeStr_9037 = param1.readBoolean();
         _SafeStr_8355 = param1.readInteger();
         _SafeStr_9981 = param1.readBoolean();
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               _SafeStr_5296 = "s";
               break;
            case 1:
               _SafeStr_5296 = "i";
               break;
            case 2:
               _SafeStr_5296 = "cl";
               break;
            default:
               _SafeStr_5296 = "s";
         }
      }
      
      public function get itemTypeId() : int
      {
         return _SafeStr_9134;
      }
      
      public function get startTime() : int
      {
         return _startTime;
      }
      
      public function get endTime() : int
      {
         return _endTime;
      }
      
      public function get regionLocked() : Boolean
      {
         return _SafeStr_9037;
      }
      
      public function get price() : int
      {
         return _SafeStr_8355;
      }
      
      public function get limitedEdition() : Boolean
      {
         return _SafeStr_9981;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_5296;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4500 = "_-ql"
 * @identifier _SafeStr_5296 = "_-W19"
 * @identifier _SafeStr_8355 = "_-J2l"
 * @identifier _SafeStr_9037 = "_-yt"
 * @identifier _SafeStr_9134 = "_-T13"
 * @identifier _SafeStr_9981 = "_-e1Q"
 */
