package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_2102._SafeCls_2316;
   import _SafePkg_1708._SafeCls_1924;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.avatar.events.AvatarUpdateEvent;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class AvatarImageWidget implements ILandingViewWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _SafeStr_6520:_SafeCls_2270;
      
      private var _SafeStr_6560:_SafeCls_1924;
      
      private var _SafeStr_6633:_SafeCls_2316;
      
      public function AvatarImageWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
         _SafeStr_6560 = new _SafeCls_1924(onUserObject);
         _SafeStr_6633 = new _SafeCls_2316(onUserChange);
         _landingView.communicationManager.addHabboConnectionMessageEvent(_SafeStr_6560);
         _landingView.communicationManager.addHabboConnectionMessageEvent(_SafeStr_6633);
         _landingView.avatarEditor.events.addEventListener("AVATAR_FIGURE_UPDATED",onAvatarFigureUpdated);
      }
      
      public function get container() : _SafeCls_1728
      {
         return _SafeStr_6520;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6560 != null)
         {
            _landingView.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_6560);
            _SafeStr_6560 = null;
         }
         if(_SafeStr_6633 != null)
         {
            _landingView.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_6633);
            _SafeStr_6633 = null;
         }
         if(_landingView != null)
         {
            _landingView.avatarEditor.events.removeEventListener("AVATAR_FIGURE_UPDATED",onAvatarFigureUpdated);
            _landingView = null;
         }
         _SafeStr_6520 = null;
      }
      
      public function initialize() : void
      {
         _SafeStr_6520 = _SafeCls_2270(_landingView.getXmlWindow("avatar_image"));
      }
      
      public function refresh() : void
      {
         refreshAvatarInfo();
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      private function onUserObject(param1:_SafeCls_1924) : void
      {
         refreshAvatarInfo(param1.getParser().figure);
      }
      
      private function onUserChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2316 = param1 as _SafeCls_2316;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.id == -1)
         {
            refreshAvatarInfo(_loc2_.figure);
         }
      }
      
      private function onAvatarFigureUpdated(param1:AvatarUpdateEvent) : void
      {
         refreshAvatarInfo(param1.figure);
      }
      
      private function refreshAvatarInfo(param1:String = null) : void
      {
         var _loc2_:_SafeCls_2592 = null;
         if(!param1 && _landingView.sessionDataManager)
         {
            param1 = _landingView.sessionDataManager.figure;
         }
         if(_SafeStr_6520 != null)
         {
            _loc2_ = _SafeStr_6520.widget as _SafeCls_2592;
            if(_loc2_ != null)
            {
               _loc2_.figure = param1;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2316 = "_-92"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_6520 = "_-c10"
 * @identifier _SafeStr_6560 = "_-gb"
 * @identifier _SafeStr_6633 = "_-jA"
 */
