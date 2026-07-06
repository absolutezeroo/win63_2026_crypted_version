package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3528;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2661;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2869;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.chests._SafeCls_4290;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.chests._SafeCls_4288;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.chests._SafeCls_4282;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.chests._SafeCls_4405;
   
   public class ActionTypes implements _SafeCls_2661
   {
      
      private var _types:Array = [];
      
      public function ActionTypes()
      {
         super();
         this._types.push(new _SafeCls_4085());
         this._types.push(new _SafeCls_4433());
         this._types.push(new _SafeCls_4362());
         this._types.push(new _SafeCls_4238());
         this._types.push(new GiveScore());
         this._types.push(new _SafeCls_4348());
         this._types.push(new _SafeCls_4439());
         this._types.push(new _SafeCls_4361());
         this._types.push(new _SafeCls_4038());
         this._types.push(new _SafeCls_4211());
         this._types.push(new _SafeCls_4206());
         this._types.push(new _SafeCls_4268());
         this._types.push(new _SafeCls_4136());
         this._types.push(new _SafeCls_4094());
         this._types.push(new _SafeCls_4270());
         this._types.push(new _SafeCls_4307());
         this._types.push(new _SafeCls_4274());
         this._types.push(new KickFromRoom());
         this._types.push(new _SafeCls_4144());
         this._types.push(new _SafeCls_4231());
         this._types.push(new _SafeCls_4230());
         this._types.push(new _SafeCls_4365());
         this._types.push(new _SafeCls_4127());
         this._types.push(new _SafeCls_4421());
         this._types.push(new _SafeCls_4278());
         this._types.push(new _SafeCls_4292());
         this._types.push(new _SafeCls_4061());
         this._types.push(new SetFurniAltitude());
         this._types.push(new SendSignal());
         this._types.push(new _SafeCls_4182());
         this._types.push(new _SafeCls_4060());
         this._types.push(new _SafeCls_4186());
         this._types.push(new _SafeCls_4265());
         this._types.push(new _SafeCls_4088());
         this._types.push(new _SafeCls_4279());
         this._types.push(new _SafeCls_4067());
         this._types.push(new _SafeCls_4219());
         this._types.push(new _SafeCls_4139());
         this._types.push(new _SafeCls_4333());
         this._types.push(new _SafeCls_4021());
         this._types.push(new TeleportToRoom());
         this._types.push(new _SafeCls_4282());
         this._types.push(new _SafeCls_4405());
         this._types.push(new _SafeCls_4288());
         this._types.push(new _SafeCls_4290());
         this._types.push(new _SafeCls_3593());
         this._types.push(new ProgressAchievement());
         this._types.push(new _SafeCls_4020());
         this._types.push(new _SafeCls_4197());
         this._types.push(new _SafeCls_4133());
         this._types.push(new _SafeCls_4065());
         this._types.push(new _SafeCls_4194());
         this._types.push(new MoveAsGroup());
         this._types.push(new ProgressRewardTrack());
         this._types.push(new _SafeCls_4401());
      }
      
      public function get types() : Array
      {
         return _types;
      }
      
      public function getByCode(param1:int) : ActionType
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
         return param1 as _SafeCls_3528 != null;
      }
      
      public function getKey() : String
      {
         return "action";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeCls_2869 = "_-tV"
 * @identifier _SafeCls_3528 = "_-B2N"
 * @identifier _SafeCls_3593 = "_-P1k"
 * @identifier _SafeCls_4020 = "_-aE"
 * @identifier _SafeCls_4021 = "_-i3"
 * @identifier _SafeCls_4038 = "_-M2b"
 * @identifier _SafeCls_4060 = "_-w1L"
 * @identifier _SafeCls_4061 = "_-m1Q"
 * @identifier _SafeCls_4065 = "_-at"
 * @identifier _SafeCls_4067 = "_-BU"
 * @identifier _SafeCls_4085 = "_-L29"
 * @identifier _SafeCls_4088 = "_-h1M"
 * @identifier _SafeCls_4094 = "_-ha"
 * @identifier _SafeCls_4127 = "_-QV"
 * @identifier _SafeCls_4133 = "_-V13"
 * @identifier _SafeCls_4136 = "_-1Z"
 * @identifier _SafeCls_4139 = "_-jr"
 * @identifier _SafeCls_4144 = "_-MH"
 * @identifier _SafeCls_4182 = "_-82"
 * @identifier _SafeCls_4186 = "_-G2p"
 * @identifier _SafeCls_4194 = "_-F27"
 * @identifier _SafeCls_4197 = "_-Y1I"
 * @identifier _SafeCls_4206 = "_-L1e"
 * @identifier _SafeCls_4211 = "_-h1y"
 * @identifier _SafeCls_4219 = "_-52S"
 * @identifier _SafeCls_4230 = "_-B2L"
 * @identifier _SafeCls_4231 = "_-E2W"
 * @identifier _SafeCls_4238 = "_-Ze"
 * @identifier _SafeCls_4265 = "_-Fl"
 * @identifier _SafeCls_4268 = "_-BV"
 * @identifier _SafeCls_4270 = "_-li"
 * @identifier _SafeCls_4274 = "_-S2s"
 * @identifier _SafeCls_4278 = "_-69"
 * @identifier _SafeCls_4279 = "_-M1a"
 * @identifier _SafeCls_4282 = "_-E1c"
 * @identifier _SafeCls_4288 = "_-E1W"
 * @identifier _SafeCls_4290 = "_-41H"
 * @identifier _SafeCls_4292 = "_-B2z"
 * @identifier _SafeCls_4307 = "_-Q6"
 * @identifier _SafeCls_4333 = "_-X24"
 * @identifier _SafeCls_4348 = "_-tU"
 * @identifier _SafeCls_4361 = "_-sG"
 * @identifier _SafeCls_4362 = "_-2j"
 * @identifier _SafeCls_4365 = "_-J1t"
 * @identifier _SafeCls_4401 = "_-31B"
 * @identifier _SafeCls_4405 = "_-M1D"
 * @identifier _SafeCls_4421 = "_-91O"
 * @identifier _SafeCls_4433 = "_-C1Q"
 * @identifier _SafeCls_4439 = "_-G3"
 */
