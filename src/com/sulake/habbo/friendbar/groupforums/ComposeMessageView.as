package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3561;
   import _SafePkg_2470._SafeCls_3303;
   import _SafePkg_2470._SafeCls_3284;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.utils.FriendlyTime;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class ComposeMessageView
   {
      
      public static const SUBJECT_MIN_LENGTH:int = 10;
      
      public static const SUBJECT_MAX_LENGTH:int = 120;
      
      public static const MESSAGE_MIN_LENGTH:int = 10;
      
      public static const MESSAGE_MAX_LENGTH:int = 4000;
      
      public static const _SafeStr_11134:int = 30000;
      
      private var _SafeStr_4593:GroupForumController;
      
      private var _SafeStr_4684:GroupForumView;
      
      private var _SafeStr_4902:Timer;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5501:ITextFieldWindow;
      
      private var _SafeStr_5572:ITextFieldWindow;
      
      private var _SafeStr_5379:_SafeCls_1728;
      
      private var _status:_SafeCls_1728;
      
      private var _SafeStr_4633:_SafeCls_3303;
      
      private var _SafeStr_5759:_SafeCls_3284;
      
      private var _hasErrors:Boolean = false;
      
      private var _SafeStr_7215:Boolean = false;
      
      public function ComposeMessageView(param1:GroupForumView, param2:int, param3:int, param4:_SafeCls_3303, param5:_SafeCls_3284, param6:_SafeCls_3561)
      {
         super();
         _SafeStr_4684 = param1;
         _SafeStr_4593 = _SafeStr_4684.controller;
         _SafeStr_4633 = param4;
         _SafeStr_5759 = param5;
         _window = _SafeCls_2110(_SafeStr_4593.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_compose_message_xml())));
         _window.x = param2;
         var _loc7_:int = int(_SafeStr_4593.windowManager.getDesktop(1).width);
         if(_window.x + _window.width > _loc7_)
         {
            _window.x = _loc7_ - _window.width;
         }
         _window.y = param3;
         initControls(param6);
         if(_status.caption.length == 0)
         {
            _status.caption = _SafeStr_4593.localizationManager.getLocalization("groupforum.compose.reply_hint");
         }
         _SafeStr_4902 = new Timer(1000,0);
         _SafeStr_4902.addEventListener("timer",onTimerEvent);
         _SafeStr_4902.start();
      }
      
      public function focus(param1:_SafeCls_3303, param2:_SafeCls_3284, param3:_SafeCls_3561) : void
      {
         if(!_SafeStr_7215)
         {
            _SafeStr_4633 = param1;
            if(_SafeStr_5759 != null && param2 == null)
            {
               _SafeStr_5501.text = "";
            }
            _SafeStr_5759 = param2;
            initControls(param3);
         }
         _window.activate();
      }
      
      private function initControls(param1:_SafeCls_3561) : void
      {
         var _loc3_:IRegionWindow = GroupForumView.initTopAreaForForum(_window,_SafeStr_4633);
         _loc3_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc3_.addEventListener("WME_CLICK",onTopAreaClick);
         var _loc5_:_SafeCls_1728 = _window.findChildByName("thread_subject_header");
         _SafeStr_5501 = _window.findChildByName("thread_subject") as ITextFieldWindow;
         if(_SafeStr_5759)
         {
            _loc5_.caption = _SafeStr_4593.localizationManager.getLocalization("groupforum.compose.subject_replying_to");
            _SafeStr_5501.text = _SafeStr_5759.header;
            _SafeStr_5501.disable();
         }
         else
         {
            _loc5_.caption = _SafeStr_4593.localizationManager.getLocalization("groupforum.compose.subject");
            _SafeStr_5501.addEventListener("WKE_KEY_UP",onHeaderKeyUpEvent);
            _SafeStr_5501.maxChars = 120;
            _SafeStr_5501.enable();
         }
         _SafeStr_5572 = _window.findChildByName("message_text") as ITextFieldWindow;
         _SafeStr_5572.removeEventListener("WKE_KEY_UP",onMessageKeyUpEvent);
         _SafeStr_5572.addEventListener("WKE_KEY_UP",onMessageKeyUpEvent);
         _SafeStr_5572.maxChars = 4000;
         if(param1 != null)
         {
            addQuote(param1);
         }
         var _loc2_:_SafeCls_1728 = _window.findChildByName("cancel_btn");
         _loc2_.removeEventListener("WME_CLICK",onCancelButtonClick);
         _loc2_.addEventListener("WME_CLICK",onCancelButtonClick);
         var _loc4_:_SafeCls_1728 = _window.findChildByName("header_button_close");
         _loc4_.removeEventListener("WME_CLICK",onCancelButtonClick);
         _loc4_.addEventListener("WME_CLICK",onCancelButtonClick);
         _SafeStr_5379 = _window.findChildByName("post_btn");
         _SafeStr_5379.removeEventListener("WME_CLICK",onPostButtonClick);
         _SafeStr_5379.addEventListener("WME_CLICK",onPostButtonClick);
         _status = _window.findChildByName("status_text");
         validateInputs();
      }
      
      private function addQuote(param1:_SafeCls_3561) : void
      {
         var _loc2_:* = undefined;
         var _loc4_:StringBuffer = new StringBuffer();
         _loc4_.add(_SafeStr_5572.text);
         if(_loc4_.length > 0)
         {
            _loc4_.add("\r\r");
         }
         _loc4_.add(_SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.compose.reply_template","","author_name",param1.authorName,"creation_time",_SafeStr_4684.getAsDaysHoursMinutes(param1.creationTimeAsSecondsAgo)));
         _loc4_.add("\r");
         var _loc5_:Array = param1.messageText.split("\r");
         var _loc6_:Boolean = false;
         for each(var _loc3_ in _loc5_)
         {
            _loc2_ = MessageListView._SafeStr_8609.exec(_loc3_);
            if(_loc2_ != null)
            {
               if(!_loc6_)
               {
                  _loc6_ = true;
                  _loc4_.add("> ").add(_SafeStr_4593.localizationManager.getLocalization("groupforum.compose.skipped_quote")).add("\r");
               }
            }
            else
            {
               _loc4_.add("> ").add(_loc3_).add("\r");
               _loc6_ = false;
            }
         }
         _loc4_.add("\r");
         _SafeStr_5572.text = _loc4_.toString();
      }
      
      public function dispose() : void
      {
         _SafeStr_4902.stop();
         _SafeStr_4902.removeEventListener("timer",onTimerEvent);
         _SafeStr_4902 = null;
         _SafeStr_4593.composeMessageView = null;
         _window.dispose();
         _window = null;
      }
      
      private function onTimerEvent(param1:TimerEvent) : void
      {
         validateInputs();
      }
      
      private function onHeaderKeyUpEvent(param1:WindowKeyboardEvent) : void
      {
         validateInputs();
      }
      
      private function onMessageKeyUpEvent(param1:WindowKeyboardEvent) : void
      {
         validateInputs();
      }
      
      private function onTopAreaClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.context.createLinkEvent("group/" + _SafeStr_4633.groupId);
      }
      
      private function onPostButtonClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7215)
         {
            return;
         }
         validateInputs();
         if(_hasErrors)
         {
            return;
         }
         _SafeStr_7215 = true;
         _SafeStr_5501.disable();
         _SafeStr_5572.disable();
         _SafeStr_5379.disable();
         _status.caption = _SafeStr_4593.localizationManager.getLocalization("groupforum.compose.posting");
         if(_SafeStr_5759)
         {
            _SafeStr_4593.postNewMessage(_SafeStr_4633.groupId,_SafeStr_5759.threadId,_SafeStr_5572.text);
         }
         else
         {
            _SafeStr_4593.postNewThread(_SafeStr_4633.groupId,_SafeStr_5501.text,_SafeStr_5572.text);
         }
      }
      
      private function onCancelButtonClick(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      private function validateInputs() : void
      {
         var _loc1_:int = 0;
         _hasErrors = false;
         if(!_SafeStr_5759)
         {
            if(_SafeStr_5501.text.length <= 10)
            {
               _hasErrors = true;
               _status.caption = _SafeStr_4593.localizationManager.getLocalization("groupforum.compose.subject_too_short");
            }
         }
         if(!_hasErrors && _SafeStr_5572.text.length <= 10)
         {
            _hasErrors = true;
            _status.caption = _SafeStr_4593.localizationManager.getLocalization("groupforum.compose.message_too_short");
         }
         if(!_hasErrors && !_SafeStr_7215)
         {
            _loc1_ = getTimer() - _SafeStr_4593.lastPostTime;
            if(_loc1_ < 30000)
            {
               _hasErrors = true;
               _status.caption = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.compose.post_cooldown","","time_remaining",FriendlyTime.getFriendlyTime(_SafeStr_4593.localizationManager,(30000 - _loc1_) / 1000 + 1,"",1));
            }
         }
         if(!_SafeStr_7215 && !_hasErrors)
         {
            _SafeStr_5379.enable();
            _status.caption = "";
         }
         else
         {
            _SafeStr_5379.disable();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4633 = "_-Gu"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5379 = "_-j1S"
 * @identifier _SafeStr_5501 = "_-N1m"
 * @identifier _SafeStr_5572 = "_-X2t"
 * @identifier _SafeStr_5759 = "_-b1Y"
 * @identifier _SafeStr_7215 = "_-K2X"
 * @identifier _SafeStr_8609 = "_-wx"
 * @identifier _SafeStr_11134 = "_-OY"
 */
