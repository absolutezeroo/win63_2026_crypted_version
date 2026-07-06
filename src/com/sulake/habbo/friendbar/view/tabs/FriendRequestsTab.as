package com.sulake.habbo.friendbar.view.tabs
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.data.FriendRequest;
   import flash.display.BitmapData;
   
   public class FriendRequestsTab extends Tab
   {
      
      protected static const REQUESTS_WINDOW_RESOURCE:String = "friend_requests_tab_xml";
      
      protected static const ICON:String = "icon";
      
      protected static const LABEL:String = "label";
      
      protected static const HEADER:String = "header";
      
      protected static const CANVAS:String = "canvas";
      
      protected static const BUBBLE:String = "bubble";
      
      protected static const REQUEST_LIST:String = "request_entity_list";
      
      protected static const NAME:String = "name";
      
      protected static const COUNTER:String = "badge_counter";
      
      protected static const REGION_PROFILE:String = "region_profile";
      
      protected static const REGION_PROFILE_NAME:String = "region_profile_name";
      
      protected static const _SafeStr_10791:String = "button_accept_all";
      
      protected static const _SafeStr_10750:String = "click_area_discard_all";
      
      protected static const _SafeStr_10556:String = "button_close";
      
      protected static const BUTTON_ACCEPT:String = "button_accept";
      
      protected static const _SafeStr_10827:String = "click_area_discard";
      
      protected static const _SafeStr_11303:String = "text_discard";
      
      private static var _SafeStr_8552:FriendRequestsTab;
      
      private static const DEFAULT_COLOR:uint = 4294625561;
      
      private static const _SafeStr_10647:uint = 4294957414;
      
      private static const _SafeStr_10694:uint = 4289431312;
      
      private static const _SafeStr_10547:uint = 4290616362;
      
      private static const REGION_REJECT_COLOR_EXPOSED:uint = 16770666;
      
      private static const REGION_REJECT_COLOR_NORMAL:uint = 16777215;
      
      private var _SafeStr_5001:Array;
      
      private var _SafeStr_8082:Boolean = false;
      
      private var _entity:_SafeCls_1828;
      
      public function FriendRequestsTab()
      {
         super();
         _window = allocateRequestsTabWindow();
      }
      
      public static function allocate(param1:Array) : FriendRequestsTab
      {
         var _loc2_:FriendRequestsTab = _SafeStr_8552 ? _SafeStr_8552 : new FriendRequestsTab();
         _loc2_._SafeStr_4656 = false;
         _loc2_._SafeStr_5001 = param1;
         _loc2_._window.findChildByName("badge_counter").caption = String(param1.length);
         return _loc2_;
      }
      
      override public function dispose() : void
      {
         if(_window)
         {
            releaseRequestsTabWindow(_window);
            _window = null;
         }
         if(_entity)
         {
            _entity.dispose();
            _entity = null;
         }
         super.dispose();
      }
      
      override public function recycle() : void
      {
         var _loc1_:_SafeCls_3721 = null;
         var _loc2_:IItemListWindow = null;
         if(!disposed)
         {
            if(!_SafeStr_4656)
            {
               if(_window)
               {
                  _loc1_ = _window.findChildByName("bubble") as _SafeCls_3721;
                  if(_loc1_)
                  {
                     _loc2_ = _loc1_.content.getChildByName("request_entity_list") as IItemListWindow;
                     if(_loc2_)
                     {
                        while(_loc2_.numListItems > 0)
                        {
                           _loc2_.removeListItemAt(0).dispose();
                        }
                     }
                  }
               }
               _SafeStr_8082 = false;
               _SafeStr_5001 = null;
               _SafeStr_4656 = true;
               _SafeStr_8552 = this;
            }
         }
      }
      
      override public function select(param1:Boolean) : void
      {
         var _loc3_:_SafeCls_3721 = null;
         var _loc7_:IItemListWindow = null;
         var _loc8_:_SafeCls_1828 = null;
         var _loc2_:FriendRequest = null;
         var _loc5_:_SafeCls_2133 = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:BitmapData = null;
         if(!selected)
         {
            if(_window)
            {
               _loc3_ = _window.findChildByName("bubble") as _SafeCls_3721;
               if(_loc3_)
               {
                  _loc3_.visible = true;
                  if(!_SafeStr_8082)
                  {
                     _loc7_ = _loc3_.content.getChildByName("request_entity_list") as IItemListWindow;
                     if(_loc7_)
                     {
                        _loc9_ = 0;
                        _loc6_ = 0;
                        while(_loc6_ < _SafeStr_5001.length)
                        {
                           _loc8_ = _entity.clone() as _SafeCls_1828;
                           _loc8_.color = _loc6_ % 2 == 0 ? 4289431312 : 4290616362;
                           _loc2_ = _SafeStr_5001[_loc6_];
                           _loc8_.id = _loc2_.id;
                           _loc8_.findChildByName("name").caption = _loc2_.name;
                           _loc5_ = _loc8_.findChildByName("canvas") as _SafeCls_2133;
                           _loc4_ = VIEW.getAvatarFaceBitmap(_loc2_.figure);
                           if(_loc4_)
                           {
                              _loc5_.disposesBitmap = false;
                              _loc5_.bitmap = _loc4_;
                              _loc5_.width = _loc4_.width;
                              _loc5_.height = _loc4_.height;
                              _loc5_.disposesBitmap = true;
                           }
                           _loc7_.addListItem(_loc8_);
                           _loc9_ += _loc8_.height + _loc7_.spacing;
                           _loc6_++;
                        }
                        _loc7_.height = _loc9_;
                     }
                  }
                  _SafeStr_8082 = true;
               }
            }
            super.select(param1);
         }
      }
      
      override public function deselect(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         if(selected)
         {
            if(_window)
            {
               _loc2_ = _window.findChildByName("bubble");
               if(_loc2_)
               {
                  _loc2_.visible = false;
               }
            }
            super.deselect(param1);
         }
      }
      
      override protected function expose() : void
      {
         super.expose();
         _window.color = exposed ? 4294957414 : 4294625561;
         ITextWindow(_window.findChildByTag("label")).underline = exposed;
      }
      
      override protected function conceal() : void
      {
         super.conceal();
         _window.color = exposed ? 4294957414 : 4294625561;
         ITextWindow(_window.findChildByTag("label")).underline = exposed;
      }
      
      private function allocateRequestsTabWindow() : _SafeCls_1828
      {
         var _loc8_:BitmapDataAsset = null;
         var _loc1_:_SafeCls_1828 = WINDOWING.buildFromXML(ASSETS.getAssetByName("friend_requests_tab_xml").content as XML) as _SafeCls_1828;
         var _loc7_:_SafeCls_2133 = _SafeCls_2133(_loc1_.findChildByName("canvas"));
         var _loc6_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("header"));
         var _loc5_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("region_profile"));
         var _loc2_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("region_profile_name"));
         var _loc4_:_SafeCls_3721 = _loc1_.findChildByName("bubble") as _SafeCls_3721;
         _loc1_.x = 0;
         _loc1_.y = 0;
         _loc1_.width = WIDTH;
         _loc1_.height = HEIGHT;
         _loc1_.addEventListener("WME_CLICK",onMouseClick);
         _loc1_.addEventListener("WME_OVER",onMouseOver);
         _loc1_.addEventListener("WME_OUT",onMouseOut);
         _loc6_.addEventListener("WME_CLICK",onMouseClick);
         _loc6_.addEventListener("WME_OVER",onMouseOver);
         _loc6_.addEventListener("WME_OUT",onMouseOut);
         _loc5_.toolTipCaption = _SafeStr_4996.getLocalization("infostand.profile.link.tooltip","");
         _loc5_.toolTipDelay = 100;
         _loc2_.toolTipCaption = _SafeStr_4996.getLocalization("infostand.profile.link.tooltip","");
         _loc2_.toolTipDelay = 100;
         _loc7_.disposesBitmap = true;
         _loc4_.visible = false;
         _loc4_.y = -(_loc4_.height - (_loc4_.height - _loc4_.margins.bottom)) - 1;
         _loc4_.procedure = bubbleEventProc;
         _loc8_ = ASSETS.getAssetByName("add_friends_icon_png") as BitmapDataAsset;
         var _loc3_:_SafeCls_2133 = _loc1_.findChildByName("icon") as _SafeCls_2133;
         _loc3_.disposesBitmap = false;
         _loc3_.bitmap = _loc8_.content as BitmapData;
         var _loc9_:IItemListWindow = _loc4_.content.getChildByName("request_entity_list") as IItemListWindow;
         _entity = _loc9_.removeListItemAt(0) as _SafeCls_1828;
         return _loc1_;
      }
      
      private function releaseRequestsTabWindow(param1:_SafeCls_1828) : void
      {
         var _loc2_:IRegionWindow = null;
         var _loc3_:_SafeCls_2133 = null;
         if(param1 && !param1.disposed)
         {
            param1.procedure = null;
            param1.removeEventListener("WME_CLICK",onMouseClick);
            param1.removeEventListener("WME_OVER",onMouseOver);
            param1.removeEventListener("WME_OUT",onMouseOut);
            _loc2_ = IRegionWindow(param1.findChildByName("header"));
            _loc2_.removeEventListener("WME_CLICK",onMouseClick);
            _loc2_.removeEventListener("WME_OVER",onMouseOver);
            _loc2_.removeEventListener("WME_OUT",onMouseOut);
            param1.width = WIDTH;
            param1.height = HEIGHT;
            param1.color = 4294625561;
            _loc3_ = _SafeCls_2133(param1.findChildByName("canvas"));
            if(_loc3_)
            {
               _loc3_.bitmap = null;
            }
            ITextWindow(param1.findChildByTag("label")).underline = false;
         }
      }
      
      private function bubbleEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "button_close":
                  if(selected)
                  {
                     VIEW.deSelect(true);
                  }
                  break;
               case "button_accept_all":
                  DATA.acceptAllFriendRequests();
                  break;
               case "click_area_discard_all":
                  DATA.declineAllFriendRequests();
                  break;
               case "button_accept":
                  DATA.acceptFriendRequest(param2.parent.id);
                  break;
               case "click_area_discard":
                  DATA.declineFriendRequest(param2.parent.id);
                  break;
               case "region_profile":
                  TRACKING.trackGoogle("extendedProfile","friendBar_multipleFriendRequestsAvatar");
                  DATA.showProfile(param2.parent.id);
                  break;
               case "region_profile_name":
                  TRACKING.trackGoogle("extendedProfile","friendBar_multipleFriendRequestsName");
                  DATA.showProfile(param2.parent.id);
            }
         }
         else if(param1.type == "WME_OVER")
         {
            if(param2.name == "click_area_discard")
            {
               ITextWindow(_SafeCls_1828(param2).getChildByName("text_discard")).textColor = 16770666;
            }
            if(param2.name == "region_profile_name")
            {
               ITextWindow(_SafeCls_1828(param2).getChildByName("name")).underline = true;
            }
         }
         else if(param1.type == "WME_OUT")
         {
            if(param2.name == "click_area_discard")
            {
               ITextWindow(_SafeCls_1828(param2).getChildByName("text_discard")).textColor = 16777215;
            }
            if(param2.name == "region_profile_name")
            {
               ITextWindow(_SafeCls_1828(param2).getChildByName("name")).underline = false;
            }
         }
      }
      
      public function avatarImageReady(param1:FriendRequest, param2:BitmapData) : void
      {
         var _loc6_:IItemListWindow = null;
         var _loc7_:_SafeCls_1828 = null;
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_2133 = null;
         if(disposed)
         {
            return;
         }
         var _loc4_:_SafeCls_3721 = _window.findChildByName("bubble") as _SafeCls_3721;
         if(_loc4_)
         {
            _loc6_ = _loc4_.content.getChildByName("request_entity_list") as IItemListWindow;
            if(_loc6_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc6_.numListItems)
               {
                  _loc7_ = _loc6_.getListItemAt(_loc5_) as _SafeCls_1828;
                  if(_loc7_.id == param1.id)
                  {
                     _loc3_ = _loc7_.findChildByName("canvas") as _SafeCls_2133;
                     _loc3_.disposesBitmap = true;
                     _loc3_.bitmap = param2;
                     _loc3_.width = param2.width;
                     _loc3_.height = param2.height;
                     return;
                  }
                  _loc5_++;
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafeStr_4656 = "_-q6"
 * @identifier _SafeStr_4996 = "_-X2"
 * @identifier _SafeStr_5001 = "_-51x"
 * @identifier _SafeStr_8082 = "_-J1c"
 * @identifier _SafeStr_8552 = "_-O1Q"
 * @identifier _SafeStr_10547 = "_-22Y"
 * @identifier _SafeStr_10556 = "_-XX"
 * @identifier _SafeStr_10647 = "_-U2J"
 * @identifier _SafeStr_10694 = "_-A1H"
 * @identifier _SafeStr_10750 = "_-7l"
 * @identifier _SafeStr_10791 = "_-k1E"
 * @identifier _SafeStr_10827 = "_-G10"
 * @identifier _SafeStr_11303 = "_-J1n"
 */
