package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2661;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class VolterHeaderPreset extends HeaderPreset
   {
      
      private var _SafeStr_7375:TextPreset;
      
      public function VolterHeaderPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:_SafeCls_2661, param6:int, param7:Function, param8:Function, param9:Function)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
      
      override protected function createTopHeaderElement(param1:String, param2:_SafeCls_2661) : WiredUIPreset
      {
         var _loc3_:TextParam = new TextParam(1,true);
         _loc3_.fontSize = _SafeStr_4572.headerNameFontSize;
         _SafeStr_7375 = _SafeStr_4640.createText(param1,_loc3_);
         return _SafeStr_4640.createSimpleListView(false,[_SafeStr_4640.createBitmapWrapperPreset("wired_type_icons_icon_" + param2.getKey()),_SafeStr_7375]);
      }
      
      override public function updateName(param1:String) : void
      {
         _SafeStr_7375.text = param1;
         resizeToWidth(_width);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7375 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_7375 = "_-L1p"
 */
