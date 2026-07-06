package com.sulake.habbo.quest.rewardtrack.view.tasks
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components.ShapeController;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.quest.rewardtrack.view.theme.RewardTrackTheme;
   
   public class RewardTrackTaskFilterButtonView implements _SafeCls_47
   {
      
      private static const _SafeStr_10485:uint = 4294967295;
      
      private static const NOT_SELECTED_TEXT_COLOR:uint = 4282664004;
      
      private var _window:IRegionWindow;
      
      private var _SafeStr_4691:int;
      
      private var _SafeStr_7636:RewardTrackTaskListView;
      
      private var _theme:RewardTrackTheme;
      
      private var _defaultNotSelectedColor:uint;
      
      private var _defaultNotSelectedBorderColor:uint;
      
      private var _active:Boolean;
      
      private var _SafeStr_5943:Boolean;
      
      private var _disposed:Boolean;
      
      public function RewardTrackTaskFilterButtonView(param1:IRegionWindow, param2:int, param3:String, param4:RewardTrackTaskListView, param5:RewardTrackTheme)
      {
         super();
         _window = param1;
         _SafeStr_4691 = param2;
         _SafeStr_7636 = param4;
         _theme = param5;
         _theme.applyTo(_window);
         _defaultNotSelectedColor = notSelectedShape.color;
         _defaultNotSelectedBorderColor = notSelectedShape.strokeColor;
         selectedView.setParamFlag(1,false);
         selectedView.interactiveCursorDisabled = true;
         buttonText.text = "${" + param3 + "}";
         _window.addEventListener("WME_CLICK",onClick);
         _window.addEventListener("WME_OVER",onMouseOver);
         _window.addEventListener("WME_OUT",onMouseOut);
      }
      
      public function setActive(param1:Boolean) : void
      {
         _active = param1;
         refreshState();
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_7636.setFilter(_SafeStr_4691);
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         refreshState();
      }
      
      private function onMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         refreshState();
      }
      
      private function refreshState() : void
      {
         selectedView.visible = _active;
         notSelectedShape.visible = !_active;
         notSelectedShape.color = !_active && _SafeStr_5943 ? _theme.lightColor : _defaultNotSelectedColor;
         notSelectedShape.strokeColor = !_active && _SafeStr_5943 ? _theme.darkColor : _defaultNotSelectedBorderColor;
         buttonText.textColor = _active ? 4294967295 : 4282664004;
         _window.interactiveCursorDisabled = _active;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _window.removeEventListener("WME_CLICK",onClick);
         _window.removeEventListener("WME_OVER",onMouseOver);
         _window.removeEventListener("WME_OUT",onMouseOut);
         _window.dispose();
         _window = null;
         _SafeStr_7636 = null;
         _theme = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function get selectedView() : _SafeCls_2013
      {
         return _window.findChildByName("selected_view") as _SafeCls_2013;
      }
      
      private function get notSelectedShape() : ShapeController
      {
         return _window.findChildByName("notselected_shape") as ShapeController;
      }
      
      private function get buttonText() : ITextWindow
      {
         return _window.findChildByName("button_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeStr_4691 = "_-bS"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_7636 = "_-B2r"
 * @identifier _SafeStr_10485 = "_-H1x"
 */
