package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3304;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class ForumSettingsView
   {
      
      private static const _SafeStr_11647:Number = 0.5;
      
      private var _SafeStr_4593:GroupForumController;
      
      private var _SafeStr_4684:GroupForumView;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_7450:ISelectorWindow;
      
      private var _SafeStr_6512:ISelectorWindow;
      
      private var _SafeStr_6825:ISelectorWindow;
      
      private var _SafeStr_7322:ISelectorWindow;
      
      private var _SafeStr_4633:_SafeCls_3304;
      
      private var _SafeStr_6877:int;
      
      private var _SafeStr_6677:int;
      
      private var _SafeStr_7723:int;
      
      private var _SafeStr_8299:int;
      
      public function ForumSettingsView(param1:GroupForumView, param2:int, param3:int, param4:_SafeCls_3304)
      {
         super();
         _SafeStr_4684 = param1;
         _SafeStr_4593 = _SafeStr_4684.controller;
         _SafeStr_4633 = param4;
         _window = _SafeCls_2110(_SafeStr_4593.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_forum_settings_xml())));
         _window.x = param2;
         var _loc5_:int = int(_SafeStr_4593.windowManager.getDesktop(1).width);
         if(_window.x + _window.width > _loc5_)
         {
            _window.x = _loc5_ - _window.width;
         }
         _window.y = param3;
         initControls();
      }
      
      private static function setSelectorState(param1:ISelectorWindow, param2:int, param3:int) : int
      {
         var _loc5_:int = 0;
         var _loc6_:ISelectableWindow = null;
         var _loc4_:_SafeCls_1728 = null;
         if(param3 < param2)
         {
            param3 = param2;
         }
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc6_ = param1.getSelectableByName(String(_loc5_));
            if(_loc6_ != null)
            {
               _loc6_.disable();
               _loc6_.blend = 0.5;
               _loc4_ = _SafeCls_1828(param1.parent).findChildByName("label" + _loc5_);
               if(_loc4_ != null)
               {
                  _loc4_.blend = 0.5;
               }
            }
            _loc5_++;
         }
         _loc5_ = param2;
         while(_loc5_ < 4)
         {
            _loc6_ = param1.getSelectableByName(String(_loc5_));
            if(_loc6_ != null)
            {
               _loc6_.enable();
               _loc6_.blend = 1;
               _loc4_ = _SafeCls_1828(param1.parent).findChildByName("label" + _loc5_);
               if(_loc4_ != null)
               {
                  _loc4_.blend = 1;
               }
               if(_loc5_ == param3)
               {
                  param1.setSelected(_loc6_);
               }
            }
            _loc5_++;
         }
         return param3;
      }
      
      private static function getSelectorState(param1:ISelectorWindow) : int
      {
         var _loc2_:ISelectableWindow = param1.getSelected();
         if(_loc2_ == null)
         {
            return 0;
         }
         return int(_loc2_.name);
      }
      
      public function focus(param1:_SafeCls_3304) : void
      {
         if(_SafeStr_4633 != param1)
         {
            _SafeStr_4633 = param1;
            initControls();
         }
         _window.activate();
      }
      
      private function initControls() : void
      {
         var _loc2_:IRegionWindow = GroupForumView.initTopAreaForForum(_window,_SafeStr_4633);
         _loc2_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc2_.addEventListener("WME_CLICK",onTopAreaClick);
         var _loc1_:_SafeCls_1728 = _window.findChildByName("cancel_btn");
         _loc1_.removeEventListener("WME_CLICK",onCancelButtonClick);
         _loc1_.addEventListener("WME_CLICK",onCancelButtonClick);
         var _loc3_:_SafeCls_1728 = _window.findChildByName("header_button_close");
         _loc3_.removeEventListener("WME_CLICK",onCancelButtonClick);
         _loc3_.addEventListener("WME_CLICK",onCancelButtonClick);
         var _loc4_:_SafeCls_1728 = _window.findChildByName("ok_btn");
         _loc4_.removeEventListener("WME_CLICK",onPostButtonClick);
         _loc4_.addEventListener("WME_CLICK",onPostButtonClick);
         _SafeStr_7450 = ISelectorWindow(_window.findChildByName("read_selector"));
         _SafeStr_7450.addEventListener("WME_OVER",onReadSelectorHover);
         addSelectorListeners(_SafeStr_7450);
         _SafeStr_6512 = ISelectorWindow(_window.findChildByName("post_message_selector"));
         _SafeStr_6512.addEventListener("WME_OVER",onPostMessageSelectorHover);
         addSelectorListeners(_SafeStr_6512);
         _SafeStr_6825 = ISelectorWindow(_window.findChildByName("post_thread_selector"));
         _SafeStr_6825.addEventListener("WME_OVER",onPostThreadSelectorHover);
         addSelectorListeners(_SafeStr_6825);
         _SafeStr_7322 = ISelectorWindow(_window.findChildByName("moderate_selector"));
         _SafeStr_7322.addEventListener("WME_OVER",onModerateSelectorHover);
         addSelectorListeners(_SafeStr_7322);
         _SafeStr_6877 = setSelectorState(_SafeStr_7450,0,_SafeStr_4633.readPermissions);
         _SafeStr_6677 = setSelectorState(_SafeStr_6512,_SafeStr_6877,_SafeStr_4633.postMessagePermissions);
         _SafeStr_7723 = setSelectorState(_SafeStr_6825,_SafeStr_6677,_SafeStr_4633.postThreadPermissions);
         _SafeStr_8299 = setSelectorState(_SafeStr_7322,2,_SafeStr_4633.moderatePermissions);
      }
      
      public function dispose() : void
      {
         _SafeStr_4593.forumSettingsView = null;
         _window.dispose();
         _window = null;
      }
      
      private function onTopAreaClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.context.createLinkEvent("group/" + _SafeStr_4633.groupId);
      }
      
      private function onPostButtonClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.updateForumSettings(_SafeStr_4633.groupId,_SafeStr_6877,_SafeStr_6677,_SafeStr_7723,_SafeStr_8299);
         dispose();
      }
      
      private function onCancelButtonClick(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      private function addSelectorListeners(param1:ISelectorWindow) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ISelectableWindow = null;
         _loc2_ = 0;
         while(_loc2_ < param1.numSelectables)
         {
            _loc3_ = param1.getSelectableAt(_loc2_);
            _loc3_.removeEventListener("WE_SELECTED",onSelectionChanged);
            _loc3_.addEventListener("WE_SELECTED",onSelectionChanged);
            _loc2_++;
         }
      }
      
      private function onSelectionChanged(param1:_SafeCls_1884) : void
      {
         _SafeStr_6877 = getSelectorState(_SafeStr_7450);
         _SafeStr_6677 = setSelectorState(_SafeStr_6512,_SafeStr_6877,getSelectorState(_SafeStr_6512));
         _SafeStr_7723 = setSelectorState(_SafeStr_6825,_SafeStr_6677,getSelectorState(_SafeStr_6825));
         _SafeStr_8299 = getSelectorState(_SafeStr_7322);
      }
      
      private function onReadSelectorHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.tracking.trackEventLogOncePerSession("InterfaceExplorer","hover","forum.can.read.seen");
      }
      
      private function onPostMessageSelectorHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.tracking.trackEventLogOncePerSession("InterfaceExplorer","hover","forum.can.post.seen");
      }
      
      private function onPostThreadSelectorHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.tracking.trackEventLogOncePerSession("InterfaceExplorer","hover","forum.can.start.thread.seen");
      }
      
      private function onModerateSelectorHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.tracking.trackEventLogOncePerSession("InterfaceExplorer","hover","forum.can.moderate.seen");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3304 = "_-X2Y"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4633 = "_-Gu"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_6512 = "_-OF"
 * @identifier _SafeStr_6677 = "_-W2x"
 * @identifier _SafeStr_6825 = "_-61H"
 * @identifier _SafeStr_6877 = "_-S7"
 * @identifier _SafeStr_7322 = "_-64"
 * @identifier _SafeStr_7450 = "_-U2g"
 * @identifier _SafeStr_7723 = "_-8c"
 * @identifier _SafeStr_8299 = "_-q14"
 * @identifier _SafeStr_11647 = "_-Xd"
 */
