package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.moderation._SafeCls_1981;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2922 extends _SafeCls_2521
   {
      
      private static var A:int = 50;
      
      private static var B:int = 40;
      
      private var _SafeStr_9548:Boolean = false;
      
      private var _SafeStr_9262:Boolean = false;
      
      public function _SafeCls_2922(param1:_SafeCls_1981, param2:_SafeCls_1828)
      {
         super(param1,param2);
         sendWarningButton.addEventListener("WME_CLICK",onSendWarningClick);
      }
      
      private function onSendWarningClick(param1:WindowMouseEvent) : void
      {
         if(warningInput.length < A)
         {
            tool.windowManager.alert("${moderation.warning.send.warn_title}",tool.localizationManager.getLocalizationWithParams("moderation.warning.send.validation_short","","x",A),0,onAlertConfirm);
            _SafeStr_9548 = true;
         }
         else if(warningInput.length > B)
         {
            tool.windowManager.alert("${moderation.warning.send.warn_title}",tool.localizationManager.getLocalizationWithParams("moderation.warning.send.validation_long","","x",B),0,onAlertConfirm);
            _SafeStr_9262 = true;
         }
      }
      
      private function onAlertConfirm(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(_SafeStr_9548 && _SafeStr_9262)
         {
            tool.setToolCompletion(2);
         }
      }
      
      private function get usernameInput() : ITextFieldWindow
      {
         return window.findChildByName("warning_username_input") as ITextFieldWindow;
      }
      
      private function get warningInput() : ITextFieldWindow
      {
         return window.findChildByName("warning_input") as ITextFieldWindow;
      }
      
      private function get sendWarningButton() : _SafeCls_2013
      {
         return window.findChildByName("send_warning_btn") as _SafeCls_2013;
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
 * @identifier _SafeCls_2521 = "_-F9"
 * @identifier _SafeCls_2922 = "_-MN"
 * @identifier _SafeStr_9262 = "_-p1Q"
 * @identifier _SafeStr_9548 = "_-K1c"
 */
