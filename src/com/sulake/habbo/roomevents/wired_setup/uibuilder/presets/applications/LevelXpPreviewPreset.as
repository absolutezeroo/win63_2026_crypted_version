package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.HtmlTextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.HtmlPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class LevelXpPreviewPreset extends WiredUIPreset
   {
      
      private static var _SafeStr_10345:Number = 9223372036854776000;
      
      private var _SafeStr_4836:SimpleListViewPreset;
      
      private var _SafeStr_4565:_SafeCls_1828;
      
      private var _previewLevels:Array;
      
      private var _SafeStr_7210:Vector.<HtmlPreset>;
      
      public function LevelXpPreviewPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array)
      {
         var _loc8_:HtmlPreset = null;
         super(param1,param2,param3);
         _previewLevels = param4;
         _SafeStr_7210 = new Vector.<HtmlPreset>();
         var _loc5_:Array = [];
         var _loc6_:HtmlTextParam = new HtmlTextParam(0);
         for each(var _loc7_ in _previewLevels)
         {
            _loc8_ = param2.createHtml(getText(_loc7_,"0"),_loc6_);
            _SafeStr_7210.push(_loc8_);
            _loc5_.push(_loc8_);
         }
         _SafeStr_4836 = param2.createSimpleListView(true,_loc5_);
         _SafeStr_4836.spacing = 1;
         _SafeStr_4565 = param2.createLayout("container_view") as _SafeCls_1828;
         _SafeStr_4565.addChild(_SafeStr_4836.window);
      }
      
      private function getText(param1:int, param2:String) : String
      {
         return _roomEvents.localization.getLocalizationWithParams("wiredfurni.params.levelup.preview.entry","","lvl","<font color=\"" + yellowColorHex + "\">" + param1 + "</font>","xp","<font color=\"" + yellowColorHex + "\">" + param2 + "</font>");
      }
      
      private function get yellowColorHex() : String
      {
         return Util.uintToHexColor(_SafeStr_4572.yellowTextColor);
      }
      
      public function setPreviewXps(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:String = null;
         var _loc4_:Number = NaN;
         _loc3_ = 0;
         while(_loc3_ < _previewLevels.length)
         {
            _loc2_ = int(_previewLevels[_loc3_]);
            _loc5_ = "Unreachable level";
            if(_loc3_ < param1.length)
            {
               _loc4_ = Number(param1[_loc3_]);
               if(_loc4_ > _SafeStr_10345)
               {
                  _loc5_ = "Out of bounds";
               }
               else
               {
                  _loc5_ = Math.round(param1[_loc3_]).toString();
               }
            }
            _SafeStr_7210[_loc3_].text = getText(_loc2_,_loc5_);
            _loc3_++;
         }
      }
      
      public function get previewLevels() : Array
      {
         return _previewLevels;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _SafeStr_4565;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_4565.width = param1;
         _SafeStr_4836.resizeToWidth(param1);
         _SafeStr_4565.height = _SafeStr_4836.window.height;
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
         _previewLevels = null;
         _SafeStr_7210 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4836 = "_-UL"
 * @identifier _SafeStr_7210 = "_-D2L"
 * @identifier _SafeStr_10345 = "_-1g"
 */
