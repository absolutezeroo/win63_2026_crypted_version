package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.moderation._SafeCls_1981;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3103 extends _SafeCls_2521
   {
      
      public function _SafeCls_3103(param1:_SafeCls_1981, param2:_SafeCls_1828)
      {
         super(param1,param2);
         sendHotelAlertButton.addEventListener("WME_CLICK",onSendClicked);
      }
      
      private function onSendClicked(param1:WindowMouseEvent) : void
      {
         tool.windowManager.simpleAlert("${notifications.broadcast.title}","",hotelAlertInput.text,"","",null,"illumina_alert_illustrations_frank_neutral_png");
         hotelAlertInput.text = "";
         tool.setToolCompletion(1);
      }
      
      private function get hotelAlertInput() : ITextFieldWindow
      {
         return window.findChildByName("hotel_alert_input") as ITextFieldWindow;
      }
      
      private function get sendHotelAlertButton() : _SafeCls_2013
      {
         return window.findChildByName("send_hotel_alert_btn") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1981 = "_-D1e"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2521 = "_-F9"
 * @identifier _SafeCls_3103 = "_-oN"
 */
