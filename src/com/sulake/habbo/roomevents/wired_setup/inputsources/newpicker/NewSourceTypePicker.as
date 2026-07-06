package com.sulake.habbo.roomevents.wired_setup.inputsources.newpicker
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.ISourceTypePicker;
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_2977;
   
   public class NewSourceTypePicker implements ISourceTypePicker
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_4791:_SafeCls_2977;
      
      private var _SafeStr_5343:_SafeCls_481 = new _SafeCls_481();
      
      private var _splitters:Vector.<_SafeCls_1828>;
      
      private var _SafeStr_4843:NewSourceTypeOption;
      
      private var _SafeStr_7486:_SafeCls_2168;
      
      private var _SafeStr_7125:_SafeCls_2168;
      
      private var _SafeStr_7417:_SafeCls_2168;
      
      private var _SafeStr_6609:_SafeCls_1828;
      
      private var _splitterBaseColor:uint;
      
      private var _SafeStr_8038:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      public function NewSourceTypePicker(param1:HabboUserDefinedRoomEvents, param2:IItemListWindow, param3:_SafeCls_2977)
      {
         super();
         _roomEvents = param1;
         _container = param2;
         _SafeStr_4791 = param3;
         _SafeStr_7486 = param2.getListItemAt(0) as _SafeCls_2168;
         _SafeStr_6609 = param2.getListItemAt(1) as _SafeCls_1828;
         _splitterBaseColor = _SafeStr_6609.getChildAt(0).color & 0xFFFFFF;
         _SafeStr_7125 = param2.getListItemAt(2) as _SafeCls_2168;
         _SafeStr_7417 = param2.getListItemAt(4) as _SafeCls_2168;
         param2.removeListItems();
      }
      
      private function clear() : void
      {
         _container.removeListItems();
         for each(var _loc2_ in _SafeStr_5343.getValues())
         {
            _loc2_.dispose();
         }
         for each(var _loc1_ in _splitters)
         {
            _loc1_.dispose();
         }
      }
      
      public function initialize(param1:Array, param2:int) : void
      {
         var _loc7_:NewSourceTypeOption = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_2168 = null;
         var _loc6_:_SafeCls_1828 = null;
         _SafeStr_8038 = true;
         if(_SafeStr_4843 != null)
         {
            _SafeStr_4843.deactivate();
            _SafeStr_4843 = null;
         }
         clear();
         _SafeStr_5343 = new _SafeCls_481();
         _splitters = new Vector.<_SafeCls_1828>();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = int(param1[_loc3_]);
            if(_loc3_ == 0)
            {
               _loc5_ = _SafeStr_7486.clone() as _SafeCls_2168;
            }
            else if(_loc3_ == param1.length - 1)
            {
               _loc5_ = _SafeStr_7417.clone() as _SafeCls_2168;
            }
            else
            {
               _loc5_ = _SafeStr_7125.clone() as _SafeCls_2168;
            }
            _loc7_ = new NewSourceTypeOption(this,_loc5_,_loc4_);
            _SafeStr_5343.add(_loc4_,_loc7_);
            _container.addListItem(_loc7_.container);
            if(_loc4_ == param2)
            {
               _SafeStr_4843 = _loc7_;
            }
            if(_loc3_ != param1.length - 1)
            {
               _loc6_ = _SafeStr_6609.clone() as _SafeCls_1828;
               _container.addListItem(_loc6_);
               _splitters.push(_loc6_);
            }
            _loc3_ += 1;
         }
         if(_SafeStr_4843 != null)
         {
            _SafeStr_4843.activate();
         }
         else if(param1.length > 0)
         {
            onClick(_SafeStr_5343.getValue(param1[0]));
         }
         _SafeStr_8038 = false;
         updateColorings();
      }
      
      public function select(param1:int) : void
      {
         for each(var _loc2_ in _SafeStr_5343.getValues())
         {
            if(param1 == _loc2_.option)
            {
               onClick(_loc2_);
            }
         }
      }
      
      internal function onClick(param1:NewSourceTypeOption) : void
      {
         if(param1 == _SafeStr_4843)
         {
            return;
         }
         if(_SafeStr_4843 != null)
         {
            _SafeStr_4843.deactivate();
            _SafeStr_4843 = null;
         }
         if(param1 != null)
         {
            _SafeStr_4843 = param1;
            _SafeStr_4843.activate();
            _SafeStr_4791.sourceType = _SafeStr_4843.option;
         }
      }
      
      private function multiplyColors(param1:uint, param2:uint) : uint
      {
         var _loc3_:uint = (param1 >> 16 & 0xFF) * (param2 >> 16 & 0xFF) / 255;
         var _loc5_:uint = (param1 >> 8 & 0xFF) * (param2 >> 8 & 0xFF) / 255;
         var _loc4_:uint = (param1 & 0xFF) * (param2 & 0xFF) / 255;
         return _loc3_ << 16 | _loc5_ << 8 | _loc4_;
      }
      
      internal function updateColorings() : void
      {
         var _loc3_:int = 0;
         var _loc5_:_SafeCls_1828 = null;
         var _loc2_:NewSourceTypeOption = null;
         var _loc4_:NewSourceTypeOption = null;
         var _loc1_:* = 0;
         if(_SafeStr_8038)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < _splitters.length)
         {
            _loc5_ = _splitters[_loc3_];
            _loc2_ = _SafeStr_5343.getValueByIndex(_loc3_);
            _loc4_ = _SafeStr_5343.getValueByIndex(_loc3_ + 1);
            _loc1_ = 16777215;
            if(_loc2_.active || !_loc4_.active && _loc2_.hovered)
            {
               _loc1_ = _loc2_.color;
            }
            else if(_loc4_.active || _loc4_.hovered)
            {
               _loc1_ = _loc4_.color;
            }
            _loc1_ = multiplyColors(_splitterBaseColor,_loc1_);
            _loc1_ = uint(_loc5_.getChildAt(0).color & -16777216 | _loc1_ & 0xFFFFFF);
            _loc5_.getChildAt(0).color = _loc1_;
            _loc3_ += 1;
         }
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         clear();
         _container.dispose();
         _container = null;
         _SafeStr_7486.dispose();
         _SafeStr_7486 = null;
         _SafeStr_7125.dispose();
         _SafeStr_7125 = null;
         _SafeStr_7417.dispose();
         _SafeStr_7417 = null;
         _SafeStr_6609.dispose();
         _SafeStr_6609 = null;
         _SafeStr_5343.dispose();
         _SafeStr_5343 = null;
         _splitters = null;
         _SafeStr_4843 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2977 = "_-11A"
 * @identifier _SafeStr_4791 = "_-E21"
 * @identifier _SafeStr_4843 = "_-Y2o"
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_6609 = "_-W24"
 * @identifier _SafeStr_7125 = "_-E2t"
 * @identifier _SafeStr_7417 = "_-W1A"
 * @identifier _SafeStr_7486 = "_-415"
 * @identifier _SafeStr_8038 = "_-YC"
 */
