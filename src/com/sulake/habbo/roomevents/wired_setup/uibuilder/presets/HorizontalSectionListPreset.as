package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class HorizontalSectionListPreset extends WiredUIPreset
   {
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _splitters:Vector.<_SafeCls_1728>;
      
      private var _SafeStr_4701:Array;
      
      public function HorizontalSectionListPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array)
      {
         var _loc5_:int = 0;
         var _loc6_:WiredUIPreset = null;
         var _loc7_:_SafeCls_1728 = null;
         super(param1,param2,param3);
         _SafeStr_4652 = param2.createLayout("horizontal_list_view") as IItemListWindow;
         _SafeStr_4652.spacing = 0;
         _splitters = new Vector.<_SafeCls_1728>();
         _SafeStr_4701 = param4;
         _loc5_ = 0;
         while(_loc5_ < param4.length)
         {
            _loc6_ = param4[_loc5_];
            if(_loc5_ > 0)
            {
               _loc7_ = param3.createSplitterVerticalView();
               _loc7_.setParamFlag(16,false);
               _splitters.push(_loc7_);
               _SafeStr_4652.addListItem(_loc7_);
            }
            _SafeStr_4652.addListItem(_loc6_.window);
            _loc5_ += 1;
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _SafeStr_4652;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         var _loc6_:* = null;
         var _loc4_:int = 0;
         super.resizeToWidth(param1);
         var _loc8_:int = 0;
         if(_splitters.length > 0)
         {
            _loc8_ = _splitters[0].width;
         }
         var _loc10_:int = param1 - _splitters.length * _loc8_;
         var _loc5_:int = 0;
         for each(_loc6_ in _SafeStr_4701)
         {
            if(_loc6_.hasStaticWidth())
            {
               _loc10_ -= _loc6_.staticWidth;
            }
            else
            {
               _loc5_ += 1;
            }
         }
         var _loc7_:int = Math.max(0,int(_loc10_ / _loc5_));
         var _loc2_:WiredUIPreset = null;
         var _loc3_:int = 0;
         for each(_loc6_ in _SafeStr_4701)
         {
            if(_loc6_.hasStaticWidth())
            {
               _loc6_.resizeToWidth(_loc6_.staticWidth);
            }
            else
            {
               _loc2_ = _loc6_;
               _loc6_.resizeToWidth(_loc7_);
               _loc10_ -= _loc7_;
            }
            _loc4_ = _loc6_.window.height;
            if(_loc4_ > _loc3_)
            {
               _loc3_ = _loc4_;
            }
         }
         if(_loc10_ > 0 && _loc2_ != null)
         {
            _loc2_.resizeToWidth(_loc7_ + _loc10_);
            if(_loc4_ > _loc3_)
            {
               _loc3_ = _loc4_;
            }
         }
         for each(var _loc9_ in _splitters)
         {
            _loc9_.height = _loc3_ + _SafeStr_4572.sectionSpacing;
         }
         _SafeStr_4652.height = _loc3_;
         _SafeStr_4652.width = param1;
         _SafeStr_4652.arrangeListItems();
      }
      
      override protected function get childPresets() : Array
      {
         return _SafeStr_4701;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_4652.dispose();
         _SafeStr_4652 = null;
         _SafeStr_4701 = null;
         _splitters = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_4701 = "_-zE"
 */
