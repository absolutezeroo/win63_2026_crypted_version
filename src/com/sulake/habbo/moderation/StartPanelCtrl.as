package com.sulake.habbo.moderation
{
   import _SafePkg_2384._SafeCls_2601;
   import _SafePkg_2184._SafeCls_2183;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class StartPanelCtrl implements _SafeCls_47
   {
      
      private var _main:ModerationManager;
      
      private var _frame:_SafeCls_2110;
      
      private var _SafeStr_5971:int;
      
      private var _isGuestRoom:Boolean;
      
      private var _SafeStr_6722:int;
      
      private var _disposed:Boolean = false;
      
      public function StartPanelCtrl(param1:ModerationManager)
      {
         super();
         _main = param1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _main = null;
            if(_frame)
            {
               _frame.dispose();
               _frame = null;
            }
         }
      }
      
      public function userSelected(param1:int, param2:String) : void
      {
         if(_frame == null)
         {
            return;
         }
         _SafeStr_5971 = param1;
         _frame.findChildByName("userinfo_but").enable();
         (_SafeCls_1828(_frame.findChildByName("userinfo_but")).findChildByName("offence_name") as ILabelWindow).textColor = 0;
         _SafeCls_1828(_frame.findChildByName("userinfo_but")).findChildByName("offence_name").caption = "User info: " + param2;
      }
      
      public function guestRoomEntered(param1:_SafeCls_2183) : void
      {
         if(_frame == null || param1 == null)
         {
            return;
         }
         _frame.findChildByName("room_tool_but").enable();
         (_SafeCls_1828(_frame.findChildByName("room_tool_but")).findChildByName("offence_name") as ILabelWindow).textColor = 0;
         enableChatlogButton();
         _isGuestRoom = true;
         _SafeStr_6722 = param1.guestRoomId;
      }
      
      public function roomExited() : void
      {
         if(_frame == null)
         {
            return;
         }
         _frame.findChildByName("room_tool_but").disable();
         _frame.findChildByName("chatlog_but").disable();
      }
      
      public function show() : void
      {
         if(_frame == null)
         {
            _frame = _SafeCls_2110(_main.getXmlWindow("start_panel"));
            _frame.findChildByName("room_tool_but").addEventListener("WME_CLICK",onRoomToolButton);
            _frame.findChildByName("chatlog_but").addEventListener("WME_CLICK",onChatlogButton);
            _frame.findChildByName("ticket_queue_but").addEventListener("WME_CLICK",onTicketQueueButton);
            _frame.findChildByName("userinfo_but").addEventListener("WME_CLICK",onUserinfoButton);
            _frame.findChildByName("room_tool_but").addEventListener("WME_OVER",onMouseOver);
            _frame.findChildByName("chatlog_but").addEventListener("WME_OVER",onMouseOver);
            _frame.findChildByName("ticket_queue_but").addEventListener("WME_OVER",onMouseOver);
            _frame.findChildByName("userinfo_but").addEventListener("WME_OVER",onMouseOver);
            _frame.findChildByName("room_tool_but").addEventListener("WME_OUT",onMouseOut);
            _frame.findChildByName("chatlog_but").addEventListener("WME_OUT",onMouseOut);
            _frame.findChildByName("ticket_queue_but").addEventListener("WME_OUT",onMouseOut);
            _frame.findChildByName("userinfo_but").addEventListener("WME_OUT",onMouseOut);
            _frame.findChildByName("userinfo_but").disable();
            _frame.findChildByName("room_tool_but").disable();
            _frame.findChildByName("chatlog_but").disable();
            (_SafeCls_1828(_frame.findChildByName("userinfo_but")).findChildByName("offence_name") as ILabelWindow).textColor = 6710886;
            (_SafeCls_1828(_frame.findChildByName("room_tool_but")).findChildByName("offence_name") as ILabelWindow).textColor = 6710886;
            (_SafeCls_1828(_frame.findChildByName("chatlog_but")).findChildByName("offence_name") as ILabelWindow).textColor = 6710886;
         }
         _frame.visible = true;
      }
      
      private function enableChatlogButton() : void
      {
         if(_main.initMsg.chatlogsPermission)
         {
            _frame.findChildByName("chatlog_but").enable();
            (_SafeCls_1828(_frame.findChildByName("chatlog_but")).findChildByName("offence_name") as ILabelWindow).textColor = 0;
         }
      }
      
      private function onMouseOver(param1:_SafeCls_1884) : void
      {
         if(!param1.window.isEnabled())
         {
            return;
         }
         (param1.window as _SafeCls_1828).findChildByName("mouseover").visible = true;
      }
      
      private function onMouseOut(param1:_SafeCls_1884) : void
      {
         (param1.window as _SafeCls_1828).findChildByName("mouseover").visible = false;
      }
      
      private function onRoomToolButton(param1:_SafeCls_1884) : void
      {
         _main.windowTracker.show(new RoomToolCtrl(_main,_SafeStr_6722),_frame,false,false,true);
      }
      
      private function onChatlogButton(param1:_SafeCls_1884) : void
      {
         _main.windowTracker.show(new ChatlogCtrl(new _SafeCls_2601(_isGuestRoom ? 0 : 1,_SafeStr_6722),_main,4,_SafeStr_6722),_frame,false,false,true);
      }
      
      private function onUserinfoButton(param1:_SafeCls_1884) : void
      {
         _main.windowTracker.show(new UserInfoFrameCtrl(_main,_SafeStr_5971),_frame,false,false,true);
      }
      
      private function onTicketQueueButton(param1:_SafeCls_1884) : void
      {
         _main.issueManager.init();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2183 = "_-oL"
 * @identifier _SafeCls_2601 = "_-kz"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6722 = "_-eY"
 */
