package com.sulake.habbo.roomevents.wired_setup.inputsources
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2326;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class SourceTypePicker implements ISourceTypePicker
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_4791:_SafeCls_2977;
      
      private var _SafeStr_5343:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_4843:SourceTypeOption;
      
      private var _SafeStr_7158:IRegionWindow;
      
      private var _SafeStr_7186:SourceTypeOption = null;
      
      private var _SafeStr_8066:SourceTypeOption = null;
      
      private var _disposed:Boolean = false;
      
      public function SourceTypePicker(param1:HabboUserDefinedRoomEvents, param2:IItemListWindow, param3:_SafeCls_2977)
      {
         super();
         _roomEvents = param1;
         _container = param2;
         _SafeStr_4791 = param3;
         _SafeStr_7158 = sourceOptionsList.getListItemAt(0) as IRegionWindow;
         sourceOptionsList.removeListItems();
      }
      
      public function initialize(param1:Array, param2:int) : void
      {
         var _loc5_:SourceTypeOption = null;
         if(_SafeStr_4843 != null)
         {
            _SafeStr_4843.deactivate();
            _SafeStr_4843 = null;
         }
         _SafeStr_7186 = null;
         _SafeStr_8066 = null;
         marginLeft.color = 4280427042;
         marginRight.color = 4280427042;
         var _loc3_:IItemListWindow = sourceOptionsList;
         _loc3_.removeListItems();
         for each(var _loc4_ in param1)
         {
            if(!_SafeStr_5343.hasKey(_loc4_))
            {
               _loc5_ = new SourceTypeOption(this,_SafeStr_7158.clone() as IRegionWindow,_loc4_);
               _SafeStr_5343.add(_loc4_,_loc5_);
            }
            else
            {
               _loc5_ = _SafeStr_5343.getValue(_loc4_);
            }
            if(_SafeStr_7186 == null)
            {
               _SafeStr_7186 = _loc5_;
            }
            _SafeStr_8066 = _loc5_;
            _loc3_.addListItem(_loc5_.container);
            if(_loc4_ == param2)
            {
               _SafeStr_4843 = _loc5_;
            }
         }
         if(_SafeStr_4843 != null)
         {
            _SafeStr_4843.activate();
         }
         else if(param1.length > 0)
         {
            onClick(_SafeStr_5343.getValue(param1[0]));
         }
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
      
      internal function colorHasUpdated(param1:SourceTypeOption) : void
      {
         if(param1 == _SafeStr_7186)
         {
            marginLeft.color = 0xFF000000 | param1.backgroundColor();
         }
         if(param1 == _SafeStr_8066)
         {
            marginRight.color = 0xFF000000 | param1.backgroundColor();
         }
      }
      
      public function set disabled(param1:Boolean) : void
      {
         var _loc2_:Number = param1 ? 0.5 : 1;
         marginLeft.blend = _loc2_;
         marginRight.blend = _loc2_;
         for each(var _loc3_ in _SafeStr_5343)
         {
            _loc3_.disabled = param1;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         _container.visible = param1;
      }
      
      internal function onClick(param1:SourceTypeOption) : void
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
         _SafeStr_7158.dispose();
         _SafeStr_7158 = null;
         for each(var _loc1_ in _SafeStr_5343.getValues())
         {
            _loc1_.dispose();
         }
         _SafeStr_5343.dispose();
         _SafeStr_5343 = null;
      }
      
      private function get marginLeft() : _SafeCls_2326
      {
         return _SafeCls_2326(_container.findChildByName("margin_item_color_left"));
      }
      
      private function get marginRight() : _SafeCls_2326
      {
         return _SafeCls_2326(_container.findChildByName("margin_item_color_right"));
      }
      
      private function get sourceOptionsList() : IItemListWindow
      {
         return IItemListWindow(_container.findChildByName("source_options_list"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2326 = "_-f8"
 * @identifier _SafeCls_2977 = "_-11A"
 * @identifier _SafeStr_4791 = "_-E21"
 * @identifier _SafeStr_4843 = "_-Y2o"
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_7158 = "_-MG"
 * @identifier _SafeStr_7186 = "_-W2T"
 * @identifier _SafeStr_8066 = "_-E17"
 */
