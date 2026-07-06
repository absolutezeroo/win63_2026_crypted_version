package com.sulake.habbo.inventory.effects
{
   import com.sulake.habbo.avatar._SafeCls_3781;
   import com.sulake.habbo.inventory.IThumbListDrawableItem;
   import com.sulake.habbo.inventory._SafeCls_1973;
   import com.sulake.habbo.ui.widget.memenu._SafeCls_3596;
   import flash.display.BitmapData;
   
   public class Effect implements _SafeCls_3596, IThumbListDrawableItem, _SafeCls_3781, _SafeCls_1973
   {
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_7909:int;
      
      private var _SafeStr_7633:int;
      
      private var _SafeStr_5977:int = 1;
      
      private var _SafeStr_6956:int;
      
      private var _SafeStr_9454:Boolean = false;
      
      private var _SafeStr_5514:Boolean = false;
      
      private var _SafeStr_7496:Boolean = false;
      
      private var _SafeStr_8039:Boolean = false;
      
      private var _SafeStr_5528:BitmapData;
      
      private var _SafeStr_9491:Date;
      
      public function Effect()
      {
         super();
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get subType() : int
      {
         return _SafeStr_7909;
      }
      
      public function get duration() : int
      {
         return _SafeStr_7633;
      }
      
      public function get amountInInventory() : int
      {
         return _SafeStr_5977;
      }
      
      public function get isPermanent() : Boolean
      {
         return _SafeStr_9454;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_5514;
      }
      
      public function get isInUse() : Boolean
      {
         return _SafeStr_8039;
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_7496;
      }
      
      public function get icon() : BitmapData
      {
         return _SafeStr_5528;
      }
      
      public function get iconImage() : BitmapData
      {
         return _SafeStr_5528;
      }
      
      public function get secondsLeft() : int
      {
         var _loc1_:int = 0;
         if(_SafeStr_5514)
         {
            _loc1_ = _SafeStr_6956 - (new Date().valueOf() - _SafeStr_9491.valueOf()) / 1000;
            _loc1_ = Math.floor(_loc1_);
            if(_loc1_ < 0)
            {
               _loc1_ = 0;
            }
            return _loc1_;
         }
         return _SafeStr_6956;
      }
      
      public function set type(param1:int) : void
      {
         _SafeStr_4778 = param1;
      }
      
      public function set subType(param1:int) : void
      {
         _SafeStr_7909 = param1;
      }
      
      public function set duration(param1:int) : void
      {
         _SafeStr_7633 = param1;
      }
      
      public function set secondsLeft(param1:int) : void
      {
         _SafeStr_6956 = param1;
      }
      
      public function set isPermanent(param1:Boolean) : void
      {
         _SafeStr_9454 = param1;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_7496 = param1;
      }
      
      public function set isInUse(param1:Boolean) : void
      {
         _SafeStr_8039 = param1;
      }
      
      public function set iconImage(param1:BitmapData) : void
      {
         _SafeStr_5528 = param1;
      }
      
      public function set amountInInventory(param1:int) : void
      {
         _SafeStr_5977 = param1;
      }
      
      public function set isActive(param1:Boolean) : void
      {
         if(param1 && !_SafeStr_5514)
         {
            _SafeStr_9491 = new Date();
         }
         _SafeStr_5514 = param1;
      }
      
      public function setOneEffectExpired() : void
      {
         _SafeStr_5977 = _SafeStr_5977 - 1;
         if(_SafeStr_5977 < 0)
         {
            _SafeStr_5977 = 0;
         }
         _SafeStr_6956 = _SafeStr_7633;
         _SafeStr_5514 = false;
         _SafeStr_8039 = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1973 = "_-l1S"
 * @identifier _SafeCls_3596 = "_-oK"
 * @identifier _SafeCls_3781 = "_-LT"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5514 = "_-I2z"
 * @identifier _SafeStr_5528 = "_-a3"
 * @identifier _SafeStr_5977 = "_-7j"
 * @identifier _SafeStr_6956 = "_-b1A"
 * @identifier _SafeStr_7496 = "_-Sx"
 * @identifier _SafeStr_7633 = "_-K19"
 * @identifier _SafeStr_7909 = "_-Y1W"
 * @identifier _SafeStr_8039 = "_-b1u"
 * @identifier _SafeStr_9454 = "_-v1m"
 * @identifier _SafeStr_9491 = "_-8N"
 */
