package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2727;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2661;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2869;
   import com.sulake.habbo.roomevents.wired_setup.addons.chests._SafeCls_4381;
   import com.sulake.habbo.roomevents.wired_setup.addons.chests._SafeCls_4054;
   
   public class AddonTypes implements _SafeCls_2661
   {
      
      private var _types:Array = [];
      
      public function AddonTypes()
      {
         super();
         this._types.push(new _SafeCls_4109());
         this._types.push(new _SafeCls_4334());
         this._types.push(new _SafeCls_4086());
         this._types.push(new _SafeCls_4166());
         this._types.push(new NoMoveAnimation());
         this._types.push(new _SafeCls_4084());
         this._types.push(new CarryUsers());
         this._types.push(new AnimationTime());
         this._types.push(new _SafeCls_4443());
         this._types.push(new _SafeCls_4130());
         this._types.push(new _SafeCls_4254());
         this._types.push(new _SafeCls_4346());
         this._types.push(new _SafeCls_4052());
         this._types.push(new _SafeCls_4354());
         this._types.push(new _SafeCls_4011());
         this._types.push(new _SafeCls_4153());
         this._types.push(new _SafeCls_4054());
         this._types.push(new _SafeCls_4442());
         this._types.push(new _SafeCls_4381());
         this._types.push(new _SafeCls_4053());
         this._types.push(new _SafeCls_4247());
         this._types.push(new _SafeCls_4200());
         this._types.push(new _SafeCls_4387());
         this._types.push(new _SafeCls_4347());
         this._types.push(new GlobalPlaceholderAddon());
         this._types.push(new _SafeCls_4107());
      }
      
      public function getElementByCode(param1:int) : _SafeCls_2869
      {
         for each(var _loc2_ in _types)
         {
            if(_loc2_.code == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getKey() : String
      {
         return "addon";
      }
      
      public function acceptTriggerable(param1:_SafeCls_2448) : Boolean
      {
         return param1 as _SafeCls_2727 != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeCls_2727 = "_-Ap"
 * @identifier _SafeCls_2869 = "_-tV"
 * @identifier _SafeCls_4011 = "_-rG"
 * @identifier _SafeCls_4052 = "_-E"
 * @identifier _SafeCls_4053 = "_-H24"
 * @identifier _SafeCls_4054 = "_-g1K"
 * @identifier _SafeCls_4084 = "_-X1M"
 * @identifier _SafeCls_4086 = "_-DP"
 * @identifier _SafeCls_4107 = "_-uu"
 * @identifier _SafeCls_4109 = "_-m1Y"
 * @identifier _SafeCls_4130 = "_-PQ"
 * @identifier _SafeCls_4153 = "_-t15"
 * @identifier _SafeCls_4166 = "_-028"
 * @identifier _SafeCls_4200 = "_-A1F"
 * @identifier _SafeCls_4247 = "_-k1R"
 * @identifier _SafeCls_4254 = "_-H1N"
 * @identifier _SafeCls_4334 = "_-61c"
 * @identifier _SafeCls_4346 = "_-12z"
 * @identifier _SafeCls_4347 = "_-v1h"
 * @identifier _SafeCls_4354 = "_-KU"
 * @identifier _SafeCls_4381 = "_-Y5"
 * @identifier _SafeCls_4387 = "_-R2P"
 * @identifier _SafeCls_4442 = "_-X1Z"
 * @identifier _SafeCls_4443 = "_-F2L"
 */
