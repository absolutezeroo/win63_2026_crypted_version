package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class RewardRowPreset extends WiredUIPreset
   {
      
      private var _SafeStr_4836:SimpleListViewPreset;
      
      private var _SafeStr_4565:_SafeCls_1828;
      
      private var _badgeCheckbox:_SafeCls_1857;
      
      private var _SafeStr_6515:TextInputPreset;
      
      private var _SafeStr_6029:TextInputPreset;
      
      private var _SafeStr_5124:int;
      
      private var _SafeStr_8674:Boolean = true;
      
      public function RewardRowPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super(param1,param2,param3);
         _badgeCheckbox = param3.createCheckboxView();
         _SafeStr_6515 = param2.createTextInput(new TextInputParam("",100,null,-1,null,true,"Product code or badge code"));
         _SafeStr_6029 = param2.createTextInput(new TextInputParam("",3,null,50,"0-9",true,"Chance to get this reward. Value should be a number between 1 and 100"));
         _SafeStr_5124 = param3.genericHorizontalSpacing;
         _SafeStr_6029.disabled = !_SafeStr_8674;
         _SafeStr_4836 = param2.createSimpleListView(false,[wrapWindow(_badgeCheckbox,true),_SafeStr_6515,_SafeStr_6029]);
         _SafeStr_4836.spacing = _SafeStr_5124;
         _SafeStr_4565 = param2.createLayout("container_view") as _SafeCls_1828;
         _SafeStr_4565.addChild(_SafeStr_4836.window);
      }
      
      public function get code() : String
      {
         return _SafeStr_6515.text;
      }
      
      public function set code(param1:String) : void
      {
         _SafeStr_6515.text = param1 == null ? "" : param1;
      }
      
      public function get probabilityText() : String
      {
         return _SafeStr_6029.text;
      }
      
      public function set probabilityText(param1:String) : void
      {
         _SafeStr_6029.text = param1 == null ? "" : param1;
      }
      
      public function get isBadge() : Boolean
      {
         return _badgeCheckbox.isSelected;
      }
      
      public function set isBadge(param1:Boolean) : void
      {
         Util.select(_badgeCheckbox,param1);
      }
      
      public function clear() : void
      {
         code = "";
         probabilityText = "";
         isBadge = false;
      }
      
      public function setProbabilityVisible(param1:Boolean) : void
      {
         _SafeStr_8674 = param1;
         _SafeStr_6029.disabled = !_SafeStr_8674;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_4565.width = param1;
         _SafeStr_4836.resizeToWidth(param1);
         _SafeStr_4565.height = _SafeStr_4836.window.height;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _SafeStr_4565;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_4836];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_4565.dispose();
         _SafeStr_4565 = null;
         _SafeStr_4836 = null;
         _badgeCheckbox = null;
         _SafeStr_6515 = null;
         _SafeStr_6029 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4836 = "_-UL"
 * @identifier _SafeStr_5124 = "_-Nl"
 * @identifier _SafeStr_6029 = "_-lq"
 * @identifier _SafeStr_6515 = "_-Kp"
 * @identifier _SafeStr_8674 = "_-85"
 */
