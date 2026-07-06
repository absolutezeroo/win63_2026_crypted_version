package com.sulake.habbo.roomevents.wired_setup.inputsources
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.InputSourcesConf;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.*;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import flash.utils.Dictionary;
   
   public class WiredInputSourcePicker implements _SafeCls_2977, _SafeCls_47
   {
      
      public static var _SafeStr_4603:int = 0;
      
      public static var USER_SOURCE:int = 1;
      
      public static var MERGED_SOURCE:int = 2;
      
      public static var STUFF_PICKING_MODE_NONE:int = 0;
      
      public static var STUFF_PICKING_MODE_1:int = 1;
      
      public static var STUFF_PICKING_MODE_2:int = 2;
      
      private var _disposed:Boolean = false;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_5473:int;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4792:_SafeCls_2448;
      
      private var _SafeStr_4896:_SafeCls_2869;
      
      private var _selectionCache:Dictionary;
      
      private var _SafeStr_10148:String;
      
      private var _stuffPickingSpecialMode:int;
      
      private var _SafeStr_9985:Boolean;
      
      private var _SafeStr_6948:Boolean;
      
      public function WiredInputSourcePicker(param1:HabboUserDefinedRoomEvents, param2:int, param3:int)
      {
         super();
         this._roomEvents = param1;
         this._SafeStr_5473 = param2;
         this._SafeStr_4872 = param3;
         if(_SafeStr_5473 == MERGED_SOURCE)
         {
            _selectionCache = new Dictionary();
         }
      }
      
      public static function getTypeNameForSource(param1:int) : String
      {
         if(param1 == _SafeStr_4603)
         {
            return "furni";
         }
         if(param1 == USER_SOURCE)
         {
            return "users";
         }
         if(param1 == VariableExtraSourceTypes.CONTEXT_SOURCE)
         {
            return "context";
         }
         if(param1 == VariableExtraSourceTypes.GLOBAL_SOURCE)
         {
            return "global";
         }
         return "";
      }
      
      public function onChangeInputSource(param1:Boolean) : void
      {
         var _loc9_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:InputSourcesConf = _SafeStr_4792.inputSourcesConf;
         if(_SafeStr_5473 == _SafeStr_4603)
         {
            _loc9_ = _loc4_.getAllowedFurniSources(_SafeStr_4872);
            _loc2_ = int(_SafeStr_4792.furniSourceTypes[_SafeStr_4872]);
            _loc3_ = _loc9_.indexOf(_loc2_);
         }
         else if(_SafeStr_5473 == USER_SOURCE)
         {
            _loc9_ = _loc4_.getAllowedUserSources(_SafeStr_4872);
            _loc2_ = int(_SafeStr_4792.userSourceTypes[_SafeStr_4872]);
            _loc3_ = _loc9_.indexOf(_loc2_);
         }
         else
         {
            _loc7_ = _SafeStr_4896.mergedSelections()[_SafeStr_4872];
            _loc5_ = int(_loc7_[0]);
            _loc6_ = int(_loc7_[1]);
            _loc8_ = _SafeStr_4896.getMergedType(_SafeStr_4872);
            if(_loc8_ == _SafeStr_4603)
            {
               _loc9_ = _loc4_.getAllowedFurniSources(_loc5_);
               _loc2_ = int(_SafeStr_4792.furniSourceTypes[_loc5_]);
               _loc3_ = _loc9_.indexOf(_loc2_);
            }
            else
            {
               if(_loc8_ != USER_SOURCE)
               {
                  return;
               }
               _loc9_ = _loc4_.getAllowedUserSources(_loc6_);
               _loc2_ = int(_SafeStr_4792.userSourceTypes[_loc6_]);
               _loc3_ = _loc9_.indexOf(_loc2_);
            }
         }
         if(_loc3_ == -1)
         {
            _loc3_ = 0;
         }
         else if(param1)
         {
            _loc3_ = (_loc3_ + 1) % _loc9_.length;
         }
         else
         {
            _loc3_ = (_loc3_ - 1 + _loc9_.length) % _loc9_.length;
         }
         if(_SafeStr_5473 == _SafeStr_4603)
         {
            _SafeStr_4792.furniSourceTypes[_SafeStr_4872] = _loc9_[_loc3_];
         }
         else if(_SafeStr_5473 == USER_SOURCE)
         {
            _SafeStr_4792.userSourceTypes[_SafeStr_4872] = _loc9_[_loc3_];
         }
         else if(_loc8_ == _SafeStr_4603)
         {
            _SafeStr_4792.furniSourceTypes[_loc5_] = _loc9_[_loc3_];
         }
         else if(_loc8_ == USER_SOURCE)
         {
            _SafeStr_4792.userSourceTypes[_loc6_] = _loc9_[_loc3_];
         }
         refreshContainer(_SafeStr_4792,_SafeStr_4896);
      }
      
      public function set sourceType(param1:int) : void
      {
         var _loc6_:int = 0;
         if(_SafeStr_5473 != MERGED_SOURCE)
         {
            return;
         }
         var _loc2_:int = _SafeStr_4896.getMergedType(_SafeStr_4872);
         _SafeStr_4896.setMergedType(_SafeStr_4872,param1);
         var _loc7_:Array = _SafeStr_4896.mergedSelections()[_SafeStr_4872];
         var _loc5_:int = int(_loc7_[0]);
         var _loc3_:int = int(_loc7_[1]);
         if(_loc2_ == _SafeStr_4603)
         {
            _selectionCache[_loc2_] = _SafeStr_4792.furniSourceTypes[_loc5_];
         }
         else if(_loc2_ == USER_SOURCE)
         {
            _selectionCache[_loc2_] = _SafeStr_4792.userSourceTypes[_loc3_];
         }
         var _loc4_:InputSourcesConf = _SafeStr_4792.inputSourcesConf;
         if(param1 == _SafeStr_4603)
         {
            _loc6_ = int(param1 in _selectionCache ? _selectionCache[param1] : _loc4_.getAllowedFurniSources(_loc5_)[0]);
            _SafeStr_4792.furniSourceTypes[_loc5_] = _loc6_;
         }
         else if(param1 == USER_SOURCE)
         {
            _loc6_ = int(param1 in _selectionCache ? _selectionCache[param1] : _loc4_.getAllowedUserSources(_loc3_)[0]);
            _SafeStr_4792.userSourceTypes[_loc3_] = _loc6_;
         }
         refreshContainer(_SafeStr_4792,_SafeStr_4896);
      }
      
      public function refreshContainer(param1:_SafeCls_2448, param2:_SafeCls_2869) : void
      {
         var _loc14_:int = 0;
         var _loc9_:String = null;
         var _loc10_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc4_:String = null;
         var _loc13_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc12_:Array = null;
         var _loc5_:int = 0;
         if(_SafeStr_4792 != param1 || _SafeStr_4896 != param2)
         {
            _SafeStr_4792 = param1;
            _SafeStr_4896 = param2;
            if(_SafeStr_5473 == MERGED_SOURCE)
            {
               _selectionCache = new Dictionary();
            }
         }
         var _loc3_:Boolean = false;
         if(_SafeStr_5473 == _SafeStr_4603)
         {
            _loc9_ = "furni";
            _loc14_ = int(param1.furniSourceTypes[_SafeStr_4872]);
         }
         else if(_SafeStr_5473 == USER_SOURCE)
         {
            _loc9_ = "users";
            _loc14_ = int(param1.userSourceTypes[_SafeStr_4872]);
         }
         else
         {
            _loc10_ = param2.mergedSelections()[_SafeStr_4872];
            _loc7_ = int(_loc10_[0]);
            _loc8_ = int(_loc10_[1]);
            _loc11_ = param2.getMergedType(_SafeStr_4872);
            if(_loc11_ == _SafeStr_4603)
            {
               _loc9_ = "furni";
               _loc14_ = int(param1.furniSourceTypes[_loc7_]);
            }
            else if(_loc11_ == USER_SOURCE)
            {
               _loc9_ = "users";
               _loc14_ = int(param1.userSourceTypes[_loc8_]);
            }
            else
            {
               _loc3_ = true;
               _loc9_ = getTypeNameForSource(param2.getMergedType(_SafeStr_4872));
            }
         }
         if(_loc3_)
         {
            _loc4_ = "wiredfurni.params.sources." + _loc9_;
         }
         else
         {
            _loc4_ = "wiredfurni.params.sources." + _loc9_ + "." + _loc14_;
         }
         var _loc15_:String = _roomEvents.localization.getLocalization(_loc4_,_loc4_);
         _stuffPickingSpecialMode = STUFF_PICKING_MODE_NONE;
         if(_loc9_ == "furni")
         {
            _loc13_ = param1.inputSourcesConf.isDualFurniPickingMode();
            _loc6_ = wiredCtrl.hidePickFurniInstructions;
            _loc5_ = STUFF_PICKING_MODE_NONE;
            if(_loc14_ == 100 || _loc14_ == 110)
            {
               _loc12_ = wiredCtrl.getStuffIds();
               _loc5_ = STUFF_PICKING_MODE_1;
            }
            else if(_loc14_ == 101)
            {
               _loc12_ = wiredCtrl.getStuffIds2();
               _loc5_ = STUFF_PICKING_MODE_2;
            }
            if(_loc13_ && _loc5_ != STUFF_PICKING_MODE_NONE)
            {
               _stuffPickingSpecialMode = _loc5_;
            }
            if((_loc13_ || _loc6_) && _loc12_ != null)
            {
               _loc15_ += " [" + _loc12_.length + "/" + param1.furniLimit + "]";
            }
         }
         _SafeStr_9985 = _loc3_;
         _SafeStr_10148 = _loc15_;
         _SafeStr_6948 = param2.isInputSourceDisabled(_SafeStr_4872,_SafeStr_5473);
      }
      
      public function get sourceType() : int
      {
         return _SafeStr_5473;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get selectedText() : String
      {
         return _SafeStr_10148;
      }
      
      public function get isButtonsDisabled() : Boolean
      {
         return _SafeStr_9985;
      }
      
      public function get stuffPickingSpecialMode() : int
      {
         return _stuffPickingSpecialMode;
      }
      
      private function get wiredCtrl() : _SafeCls_2147
      {
         return _roomEvents.wiredCtrl;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_6948;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _roomEvents = null;
         _SafeStr_4792 = null;
         _SafeStr_4896 = null;
         _selectionCache = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2147 = "_-u1o"
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_2869 = "_-tV"
 * @identifier _SafeCls_2977 = "_-11A"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_4792 = "_-I2U"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4896 = "_-P1X"
 * @identifier _SafeStr_5473 = "_-S1Q"
 * @identifier _SafeStr_6948 = "_-Si"
 * @identifier _SafeStr_9985 = "_-71P"
 * @identifier _SafeStr_10148 = "_-Zd"
 */
