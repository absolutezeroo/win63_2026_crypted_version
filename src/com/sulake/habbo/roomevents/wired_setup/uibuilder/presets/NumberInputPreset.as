package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class NumberInputPreset extends WiredUIPreset
   {
      
      private var _SafeStr_5721:_SafeCls_1728;
      
      private var _SafeStr_4606:ITextFieldWindow;
      
      private var _SafeStr_4575:NumberInputParam;
      
      private var _SafeStr_7964:int;
      
      private var _SafeStr_8296:int;
      
      private var _latestValidValueStr:String;
      
      private var _min:int;
      
      private var _SafeStr_6640:int;
      
      private var _SafeStr_5198:int;
      
      private var _SafeStr_6187:Boolean;
      
      private var _SafeStr_7027:int;
      
      private var _SafeStr_8728:Function;
      
      private var _ignoreListeners:Boolean = false;
      
      public function NumberInputPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:NumberInputParam)
      {
         super(param1,param2,param3);
         _SafeStr_5721 = param3.createTextInputView();
         _SafeStr_4606 = _SafeStr_5721.findChildByName("field") as ITextFieldWindow;
         _SafeStr_4575 = param4;
         _SafeStr_7027 = _SafeStr_5721.width - _SafeStr_4606.width;
         if(param4.width >= 0)
         {
            _SafeStr_5721.width = param4.width + _SafeStr_7027;
         }
         _SafeStr_4606.restrict = "0123456789" + (param4.min < 0 ? "\\-" : "") + (param4.precision > 0 ? ",." : "") + (param4.nonDecimalNotations ? "xba-fA-F" : "");
         _SafeStr_6187 = param4.endsWithFive;
         _min = _SafeStr_6187 ? param4.min * 5 : param4.min;
         _SafeStr_6640 = _SafeStr_6187 ? param4.max * 5 : param4.max;
         _SafeStr_5198 = param4.precision;
         if(param4.tooltip != null)
         {
            _SafeStr_4606.toolTipCaption = param4.tooltip;
         }
         setValue(param4.initialValue);
         _SafeStr_4606.addEventListener("WE_CHANGE",onTextChange);
      }
      
      private static function swapChars(param1:String, param2:int, param3:int) : String
      {
         var _loc5_:Array = param1.split("");
         var _loc4_:String = _loc5_[param2];
         _loc5_[param2] = _loc5_[param3];
         _loc5_[param3] = _loc4_;
         return _loc5_.join("");
      }
      
      private static function isValidInt(param1:String) : Boolean
      {
         var _loc2_:RegExp = /^-?\d+$/;
         return _loc2_.test(param1);
      }
      
      public function set onValueChange(param1:Function) : void
      {
         _SafeStr_8728 = param1;
      }
      
      private function displayValue(param1:int) : String
      {
         var _loc3_:int = 0;
         var _loc2_:String = param1.toString();
         if(_SafeStr_5198 > 0)
         {
            while(_loc2_.length < _SafeStr_5198 + 1)
            {
               _loc2_ = "0" + _loc2_;
            }
            _loc2_ = _loc2_.substring(0,_loc2_.length - _SafeStr_5198) + "." + _loc2_.substring(_loc2_.length - _SafeStr_5198);
            while(_loc2_.charAt(_loc2_.length - 1) == "0")
            {
               _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
            }
            if(_loc2_.charAt(_loc2_.length - 1) == ".")
            {
               _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
            }
         }
         if(_SafeStr_5198 < 0)
         {
            _loc3_ = 0;
            while(_loc3_ > _SafeStr_5198)
            {
               _loc2_ += "0";
               _loc3_ -= 1;
            }
         }
         return _loc2_;
      }
      
      private function setValue(param1:int) : void
      {
         _ignoreListeners = true;
         _SafeStr_7964 = param1;
         _SafeStr_8296 = param1;
         _latestValidValueStr = displayValue(_SafeStr_6187 ? param1 * 5 : param1);
         _SafeStr_4606.text = _latestValidValueStr;
         _ignoreListeners = false;
      }
      
      public function set value(param1:int) : void
      {
         setValue(param1);
      }
      
      public function reset() : void
      {
         setValue(_SafeStr_4575.initialValue);
      }
      
      private function onTextChange(param1:_SafeCls_1884) : void
      {
         var _loc2_:int = 0;
         var _loc4_:RegExp = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = 0;
         if(_ignoreListeners)
         {
            return;
         }
         var _loc8_:String = _SafeStr_4606.text;
         if(_loc8_ == "" || _loc8_ == "-" && _SafeStr_4575.min < 0)
         {
            return;
         }
         var _loc3_:String = _loc8_.charAt(_loc8_.length - 1);
         if(_SafeStr_5198 == 0 && _SafeStr_6187 && _loc3_ != "0" && _loc3_ != "5")
         {
            return;
         }
         if(_SafeStr_5198 < 0 && _loc3_ == "0")
         {
            return;
         }
         if(_SafeStr_4575.nonDecimalNotations && (_loc8_.indexOf("0b") == 0 || _loc8_.indexOf("0x") == 0))
         {
            _loc2_ = _loc8_.indexOf("0b") == 0 ? parseInt(_loc8_.substr(2),2) : parseInt(_loc8_.substr(2),16);
            setValidValueAndNotify(_loc2_ < _min ? _min : (_loc2_ > _SafeStr_6640 ? _SafeStr_6640 : _loc2_));
            return;
         }
         var _loc9_:String = _loc8_.replace(",",".");
         if(_SafeStr_5198 > 0)
         {
            if(_loc9_.charAt(_loc9_.length - 1) == ".")
            {
               _loc9_ = _loc9_.substring(0,_loc9_.length - 1);
            }
            _loc4_ = /^-?([0-9]*[.])?[0-9]+$/;
            if(!_loc4_.test(_loc9_))
            {
               _ignoreListeners = true;
               _SafeStr_4606.text = _latestValidValueStr;
               _ignoreListeners = false;
               return;
            }
            _loc5_ = 0;
            while(_loc5_ < _SafeStr_5198)
            {
               _loc6_ = _loc9_.indexOf(".");
               if(_loc6_ == -1)
               {
                  _loc9_ += "0";
               }
               else
               {
                  _loc9_ = swapChars(_loc9_,_loc6_,_loc6_ + 1);
                  if(_loc9_.charAt(_loc9_.length - 1) == ".")
                  {
                     _loc9_ = _loc9_.substring(0,_loc9_.length - 1);
                  }
               }
               _loc5_++;
            }
         }
         else if(_SafeStr_5198 < 0)
         {
            _loc5_ = 0;
            while(_loc5_ > _SafeStr_5198)
            {
               if(_loc9_ == "0" || _loc9_ == "-0" || _loc9_ == "")
               {
                  break;
               }
               if(_loc9_.charAt(_loc9_.length - 1) == "0")
               {
                  _loc9_ = _loc9_.substring(0,_loc9_.length - 1);
               }
               else
               {
                  _ignoreListeners = true;
                  _SafeStr_4606.text = _latestValidValueStr;
                  _ignoreListeners = false;
               }
               _loc5_ -= 1;
            }
         }
         var _loc7_:ITextFieldWindow = _SafeStr_4606;
         if(_SafeStr_6187 && _loc9_.charAt(_loc9_.length - 1) != "0" && _loc9_.charAt(_loc9_.length - 1) != "5")
         {
            _loc7_.text = _latestValidValueStr;
            return;
         }
         _loc2_ = int(_loc9_);
         if(!isNaN(_loc2_) && isValidInt(_loc9_))
         {
            if(String(_loc2_).length <= String(_SafeStr_4575.min).length && _loc2_ < _SafeStr_4575.min && String(_SafeStr_4575.max).length > String(_SafeStr_4575.min).length)
            {
               return;
            }
            if(_loc2_ >= _min && _loc2_ <= _SafeStr_6640)
            {
               _latestValidValueStr = _loc7_.text;
            }
            else if(_loc2_ < _min)
            {
               _loc2_ = _min;
               _latestValidValueStr = displayValue(_min);
               _loc7_.text = _latestValidValueStr;
            }
            else
            {
               _loc2_ = _SafeStr_6640;
               _latestValidValueStr = displayValue(_SafeStr_6640);
               _loc7_.text = _latestValidValueStr;
            }
            setValidValueAndNotify(_SafeStr_6187 ? _loc2_ / 5 : _loc2_);
         }
         else
         {
            _loc7_.text = _latestValidValueStr;
         }
      }
      
      private function setValidValueAndNotify(param1:int) : void
      {
         _SafeStr_8296 = param1;
         if(_SafeStr_8728 != null)
         {
            _SafeStr_8728(param1);
         }
      }
      
      public function get value() : int
      {
         return _SafeStr_8296;
      }
      
      public function get number() : Number
      {
         return Number(_latestValidValueStr);
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return _SafeStr_4575.width >= 0;
      }
      
      override public function get staticWidth() : int
      {
         if(_SafeStr_4575.width >= 0)
         {
            return _SafeStr_4575.width + _SafeStr_7027;
         }
         throw new Exception("Number input with -1 width has no static width");
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         var _loc2_:int = int(_SafeStr_4575.width >= 0 ? _SafeStr_4575.width + _SafeStr_7027 : param1);
         _SafeStr_5721.width = _loc2_;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _SafeStr_5721;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_5721.dispose();
         _SafeStr_5721 = null;
         _SafeStr_4575 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4575 = "_-R1F"
 * @identifier _SafeStr_4606 = "_-7k"
 * @identifier _SafeStr_5198 = "_-Y1Z"
 * @identifier _SafeStr_5721 = "_-Q1d"
 * @identifier _SafeStr_6187 = "_-aI"
 * @identifier _SafeStr_6640 = "_-Pn"
 * @identifier _SafeStr_7027 = "_-kd"
 * @identifier _SafeStr_7964 = "_-C1J"
 * @identifier _SafeStr_8296 = "_-vK"
 * @identifier _SafeStr_8728 = "_-77"
 */
