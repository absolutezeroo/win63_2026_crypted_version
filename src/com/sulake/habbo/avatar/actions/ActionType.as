package com.sulake.habbo.avatar.actions
{
   public class ActionType
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4717:int;
      
      private var _SafeStr_6843:Array = [];
      
      private var _SafeStr_7055:Boolean = true;
      
      private var _SafeStr_7912:Boolean = true;
      
      public function ActionType(param1:XML)
      {
         super();
         _SafeStr_4872 = parseInt(param1.@value);
         _SafeStr_4717 = parseInt(param1.@value);
         var _loc3_:String = String(param1.@prevents);
         if(_loc3_ != "")
         {
            _SafeStr_6843 = _loc3_.split(",");
         }
         _SafeStr_7055 = String(param1.@preventheadturn) == "true";
         var _loc2_:String = String(param1.@animated);
         if(_loc2_ == "")
         {
            _SafeStr_7912 = true;
         }
         else
         {
            _SafeStr_7912 = _loc2_ == "true";
         }
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get value() : int
      {
         return _SafeStr_4717;
      }
      
      public function get prevents() : Array
      {
         return _SafeStr_6843;
      }
      
      public function get preventHeadTurn() : Boolean
      {
         return _SafeStr_7055;
      }
      
      public function get isAnimated() : Boolean
      {
         return _SafeStr_7912;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6843 = "_-e1B"
 * @identifier _SafeStr_7055 = "_-f1x"
 * @identifier _SafeStr_7912 = "_-J2T"
 */
