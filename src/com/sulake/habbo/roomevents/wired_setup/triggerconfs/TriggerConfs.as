package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2449;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2661;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2869;
   
   public class TriggerConfs implements _SafeCls_2661
   {
      
      private var _SafeStr_4653:Array = [];
      
      public function TriggerConfs()
      {
         super();
         this._SafeStr_4653.push(new _SafeCls_4100());
         this._SafeStr_4653.push(new _SafeCls_4108());
         this._SafeStr_4653.push(new _SafeCls_4250());
         this._SafeStr_4653.push(new TriggerOnce());
         this._SafeStr_4653.push(new _SafeCls_4319());
         this._SafeStr_4653.push(new _SafeCls_4050());
         this._SafeStr_4653.push(new AvatarEntersRoom());
         this._SafeStr_4653.push(new _SafeCls_4303());
         this._SafeStr_4653.push(new _SafeCls_4168());
         this._SafeStr_4653.push(new ScoreAchieved());
         this._SafeStr_4653.push(new _SafeCls_4327());
         this._SafeStr_4653.push(new _SafeCls_4218());
         this._SafeStr_4653.push(new _SafeCls_4360());
         this._SafeStr_4653.push(new _SafeCls_4366());
         this._SafeStr_4653.push(new _SafeCls_4120());
         this._SafeStr_4653.push(new ClockReachTime());
         this._SafeStr_4653.push(new _SafeCls_4035());
         this._SafeStr_4653.push(new _SafeCls_4199());
         this._SafeStr_4653.push(new _SafeCls_4156());
         this._SafeStr_4653.push(new _SafeCls_4376());
         this._SafeStr_4653.push(new _SafeCls_4351());
         this._SafeStr_4653.push(new _SafeCls_4341());
         this._SafeStr_4653.push(new VariableUpdate());
         this._SafeStr_4653.push(new AvatarLeavesRoom());
         this._SafeStr_4653.push(new _SafeCls_4244());
         this._SafeStr_4653.push(new _SafeCls_4336());
         this._SafeStr_4653.push(new _SafeCls_4104());
      }
      
      public function get confs() : Array
      {
         return _SafeStr_4653;
      }
      
      public function getByCode(param1:int) : _SafeCls_4034
      {
         for each(var _loc2_ in _SafeStr_4653)
         {
            if(_loc2_.code == param1)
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
         return param1 as _SafeCls_2449 != null;
      }
      
      public function getKey() : String
      {
         return "trigger";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_2449 = "_-xe"
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeCls_2869 = "_-tV"
 * @identifier _SafeCls_4034 = "_-NA"
 * @identifier _SafeCls_4035 = "_-c1C"
 * @identifier _SafeCls_4050 = "_-Y20"
 * @identifier _SafeCls_4100 = "_-A2A"
 * @identifier _SafeCls_4104 = "_-11D"
 * @identifier _SafeCls_4108 = "_-z1s"
 * @identifier _SafeCls_4120 = "_-Q1O"
 * @identifier _SafeCls_4156 = "_-W2R"
 * @identifier _SafeCls_4168 = "_-R13"
 * @identifier _SafeCls_4199 = "_-hZ"
 * @identifier _SafeCls_4218 = "_-YD"
 * @identifier _SafeCls_4244 = "_-H1R"
 * @identifier _SafeCls_4250 = "_-Ha"
 * @identifier _SafeCls_4303 = "_-t1D"
 * @identifier _SafeCls_4319 = "_-5J"
 * @identifier _SafeCls_4327 = "_-8z"
 * @identifier _SafeCls_4336 = "_-k1a"
 * @identifier _SafeCls_4341 = "_-526"
 * @identifier _SafeCls_4351 = "_-s"
 * @identifier _SafeCls_4360 = "_-U2V"
 * @identifier _SafeCls_4366 = "_-f1C"
 * @identifier _SafeCls_4376 = "_-kp"
 * @identifier _SafeStr_4653 = "_-s1g"
 */
