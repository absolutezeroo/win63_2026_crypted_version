package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3155;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2661;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2869;
   import com.sulake.habbo.roomevents.wired_setup.conditions.chests.ChestHasAmount;
   import com.sulake.habbo.roomevents.wired_setup.conditions.chests._SafeCls_4271;
   
   public class ConditionTypes implements _SafeCls_2661
   {
      
      private var _types:Array = [];
      
      public function ConditionTypes()
      {
         super();
         this._types.push(new _SafeCls_4403());
         this._types.push(new FurnisHaveAvatars());
         this._types.push(new FurnisHaveNoAvatars());
         this._types.push(new _SafeCls_4406());
         this._types.push(new _SafeCls_4317());
         this._types.push(new _SafeCls_4196());
         this._types.push(new _SafeCls_4388());
         this._types.push(new _SafeCls_4112());
         this._types.push(new HasStackedFurnis());
         this._types.push(new StuffTypeMatches());
         this._types.push(new _SafeCls_4103());
         this._types.push(new _SafeCls_4379());
         this._types.push(new _SafeCls_4337());
         this._types.push(new DontHaveStackedFurnis());
         this._types.push(new _SafeCls_4368());
         this._types.push(new _SafeCls_4118());
         this._types.push(new TriggererMatches());
         this._types.push(new TimeMatches());
         this._types.push(new DateMatches());
         this._types.push(new _SafeCls_4226());
         this._types.push(new _SafeCls_4326());
         this._types.push(new TeamHasScore());
         this._types.push(new ClockTimeMatches());
         this._types.push(new FurniHasAltitude());
         this._types.push(new _SafeCls_4308());
         this._types.push(new _SafeCls_4243());
         this._types.push(new _SafeCls_4138());
         this._types.push(new _SafeCls_4236());
         this._types.push(new _SafeCls_4119());
         this._types.push(new _SafeCls_4192());
         this._types.push(new LevelMatches());
         this._types.push(new ChestHasAmount());
         this._types.push(new _SafeCls_4271());
      }
      
      public function get types() : Array
      {
         return _types;
      }
      
      public function getByCode(param1:int) : _SafeCls_4012
      {
         for each(var _loc2_ in _types)
         {
            if(_loc2_.code == param1)
            {
               return _loc2_;
            }
            if(_loc2_.negativeCode == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getElementByCode(param1:int) : _SafeCls_2869
      {
         return getByCode(param1);
      }
      
      public function acceptTriggerable(param1:_SafeCls_2448) : Boolean
      {
         return param1 as _SafeCls_3155 != null;
      }
      
      public function getKey() : String
      {
         return "condition";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeCls_2869 = "_-tV"
 * @identifier _SafeCls_3155 = "_-ss"
 * @identifier _SafeCls_4012 = "_-lG"
 * @identifier _SafeCls_4103 = "_-P1N"
 * @identifier _SafeCls_4112 = "_-G1j"
 * @identifier _SafeCls_4118 = "_-W25"
 * @identifier _SafeCls_4119 = "_-N19"
 * @identifier _SafeCls_4138 = "_-s1d"
 * @identifier _SafeCls_4192 = "_-CX"
 * @identifier _SafeCls_4196 = "_-Y0"
 * @identifier _SafeCls_4226 = "_-FS"
 * @identifier _SafeCls_4236 = "_-E29"
 * @identifier _SafeCls_4243 = "_-y1M"
 * @identifier _SafeCls_4271 = "_-Jc"
 * @identifier _SafeCls_4308 = "_-Gc"
 * @identifier _SafeCls_4317 = "_-12M"
 * @identifier _SafeCls_4326 = "_-cW"
 * @identifier _SafeCls_4337 = "_-vo"
 * @identifier _SafeCls_4368 = "_-i1d"
 * @identifier _SafeCls_4379 = "_-L13"
 * @identifier _SafeCls_4388 = "_-r1x"
 * @identifier _SafeCls_4403 = "_-PC"
 * @identifier _SafeCls_4406 = "_-l19"
 */
