package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class UsageWarningSection extends AbstractSectionPreset
   {
      
      private var _SafeStr_8265:TextPreset;
      
      public function UsageWarningSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String)
      {
         super(param1,param2,param3);
         var _loc5_:TextParam = new TextParam(1);
         _loc5_.textColor = param3.redTextColor;
         _SafeStr_8265 = param2.createText(param4,_loc5_);
         initializeSection(l("general_box_warning"),_SafeStr_8265,SectionParam._SafeStr_5794);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_8265 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5794 = "_-FB"
 * @identifier _SafeStr_8265 = "_-T25"
 */
