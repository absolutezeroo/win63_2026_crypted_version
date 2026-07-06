package com.sulake.habbo.friendbar.talent
{
   import _SafePkg_2634._SafeCls_2729;
   import _SafePkg_2634._SafeCls_3387;
   import _SafePkg_2740._SafeCls_4079;
   import _SafePkg_2740._SafeCls_4418;
   import _SafePkg_1708._SafeCls_1924;
   import _SafePkg_2206._SafeCls_3223;
   import _SafePkg_2206._SafeCls_2785;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class TalentPromoCtrl implements _SafeCls_47
   {
      
      private static const BG_COLOR_LIGHT:uint = 4286084205;
      
      private static const BG_COLOR_DARK:uint = 4283781966;
      
      private var _SafeStr_4571:HabboTalent;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_8797:int;
      
      private var _SafeStr_9118:int;
      
      public function TalentPromoCtrl(param1:HabboTalent)
      {
         super();
         _SafeStr_4571 = param1;
      }
      
      public function dispose() : void
      {
         if(toolbarAttachAllowed())
         {
            _SafeStr_4571.toolbar.extensionView.detachExtension("talent_promo");
         }
         _SafeStr_4571 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4571 == null;
      }
      
      public function initialize() : void
      {
         if(!enabled)
         {
            return;
         }
         _SafeStr_4571.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1924(onUserObject));
         _SafeStr_4571.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2729(onTalentLevelUp));
         _SafeStr_4571.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3387(onTalentTrackLevel));
      }
      
      private function onUserObject(param1:_SafeCls_1924) : void
      {
         _SafeStr_4571.send(new _SafeCls_3223(promotedTalentTrack));
      }
      
      private function onTalentTrackLevel(param1:_SafeCls_3387) : void
      {
         var _loc2_:_SafeCls_4079 = param1.getParser();
         if(_loc2_.talentTrackName == promotedTalentTrack)
         {
            _SafeStr_8797 = _loc2_.maxLevel;
            _SafeStr_6012 = _loc2_.level;
            refresh();
         }
      }
      
      private function onTalentLevelUp(param1:_SafeCls_2729) : void
      {
         var _loc2_:_SafeCls_4418 = param1.getParser();
         if(_loc2_.talentTrackName == promotedTalentTrack)
         {
            _SafeStr_6012 = _loc2_.level;
            refresh();
         }
      }
      
      private function refresh() : void
      {
         if(!enabled || maxLevelReached)
         {
            close();
            return;
         }
         prepareWindow();
         setText("title");
         _window.x = 0;
         _window.y = 0;
         if(toolbarAttachAllowed())
         {
            _SafeStr_4571.toolbar.extensionView.attachExtension("talent_promo",_window,7);
         }
      }
      
      private function setText(param1:String) : void
      {
         _window.findChildByName(param1 + "_txt").caption = "${talentpromo." + promotedTalentTrack + "." + param1 + "}";
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_1828(_SafeStr_4571.getXmlWindow("track_promo"));
         _window.addEventListener("WME_CLICK",onCheckProgress);
         _window.addEventListener("WME_OVER",onContainerMouseOver);
         _window.addEventListener("WME_OUT",onContainerMouseOut);
         _SafeStr_9118 = _window.height;
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            if(toolbarAttachAllowed())
            {
               _SafeStr_4571.toolbar.extensionView.detachExtension("talent_promo");
            }
         }
      }
      
      private function onCheckProgress(param1:_SafeCls_1884, param2:_SafeCls_1728 = null) : void
      {
         if(param1.type == "WME_CLICK" && enabled)
         {
            _SafeStr_4571.tracking.trackTalentTrackOpen(promotedTalentTrack,"talentpromo");
            _SafeStr_4571.send(new _SafeCls_2785(promotedTalentTrack));
         }
      }
      
      private function toolbarAttachAllowed() : Boolean
      {
         return _SafeStr_4571 != null && _SafeStr_4571.toolbar != null && _SafeStr_4571.toolbar.extensionView != null && enabled;
      }
      
      private function get enabled() : Boolean
      {
         return promotedTalentTrack != "";
      }
      
      private function get promotedTalentTrack() : String
      {
         return _SafeStr_4571.getProperty("talentpromo.track");
      }
      
      private function get maxLevelReached() : Boolean
      {
         return _SafeStr_6012 >= _SafeStr_8797;
      }
      
      private function onContainerMouseOver(param1:WindowMouseEvent) : void
      {
         _window.findChildByTag("BGCOLOR").color = 4286084205;
      }
      
      private function onContainerMouseOut(param1:WindowMouseEvent) : void
      {
         _window.findChildByTag("BGCOLOR").color = 4283781966;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_2729 = "_-L7"
 * @identifier _SafeCls_2785 = "_-y18"
 * @identifier _SafeCls_3223 = "_-bR"
 * @identifier _SafeCls_3387 = "_-j1g"
 * @identifier _SafeCls_4079 = "_-01y"
 * @identifier _SafeCls_4418 = "_-wS"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_2206 = "_-y2"
 * @identifier _SafePkg_2634 = "_-AU"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_8797 = "_-r12"
 * @identifier _SafeStr_9118 = "_-ge"
 */
