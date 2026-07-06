package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetCreditFurniUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_CREDIT_FURNI:String = "RWCFUE_CREDIT_FURNI_UPDATE";
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_9198:Number;
      
      private var _isNftCredit:Boolean;
      
      public function RoomWidgetCreditFurniUpdateEvent(param1:String, param2:int, param3:Number, param4:Boolean, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_9198 = param3;
         _SafeStr_4841 = param2;
         _isNftCredit = param4;
      }
      
      public function get creditValue() : Number
      {
         return _SafeStr_9198;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get isNftCredit() : Boolean
      {
         return _isNftCredit;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_9198 = "_-h1A"
 */
