package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.moderation._SafeCls_1981;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3888 extends _SafeCls_2521
   {
      
      public function _SafeCls_3888(param1:_SafeCls_1981, param2:_SafeCls_1828)
      {
         super(param1,param2);
         getBanRadio.select();
         performBanAction.addEventListener("WME_CLICK",onBanClick);
      }
      
      private function onBanClick(param1:WindowMouseEvent) : void
      {
         usernameInput.text = tool.sessionDataManager.userName;
         getBanRadio.select();
         getDurationSelector.selection = getDurationSelector.numMenuItems - 1;
         tool.windowManager.confirm("${moderation.ban_management.do.title}",tool.localizationManager.getLocalizationWithParams("moderation.ban_management.do.desc","","action",getBanRadio.isSelected ? "BAN" : "UNBAN","user",usernameInput.text,"duration",getDurationSelector.enumerateSelection()[getDurationSelector.selection]),0,onConfirmClicked);
      }
      
      private function onConfirmClicked(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         tool.setToolCompletion(0);
      }
      
      private function get usernameInput() : ITextFieldWindow
      {
         return window.findChildByName("ban_username_input") as ITextFieldWindow;
      }
      
      private function get getBanRadio() : IRadioButtonWindow
      {
         return window.findChildByName("ban_radio") as IRadioButtonWindow;
      }
      
      private function get getUnbanRadio() : IRadioButtonWindow
      {
         return window.findChildByName("unban_radio") as IRadioButtonWindow;
      }
      
      private function get getDurationSelector() : _SafeCls_2308
      {
         return window.findChildByName("duration_selector") as _SafeCls_2308;
      }
      
      private function get performBanAction() : _SafeCls_2013
      {
         return window.findChildByName("ban_btn") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1981 = "_-D1e"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2521 = "_-F9"
 * @identifier _SafeCls_3888 = "_-L2l"
 */
