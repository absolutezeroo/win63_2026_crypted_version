package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_2008._SafeCls_4304;
   import _SafePkg_1789._SafeCls_2154;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.*;
   import com.sulake.habbo.navigator.domain.RoomSessionTags;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class PromotedRoomsListCtrl implements _SafeCls_47
   {
      
      private static const CATEGORY_SPACING:int = 5;
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_6217:UserCountRenderer;
      
      private var _SafeStr_5906:PromotedRoomsGuestRoomListCtrl;
      
      public function PromotedRoomsListCtrl(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_6217 = new UserCountRenderer(_navigator);
         _SafeStr_5906 = new PromotedRoomsGuestRoomListCtrl(_navigator);
      }
      
      public function dispose() : void
      {
         _navigator = null;
         if(_SafeStr_6217)
         {
            _SafeStr_6217.dispose();
            _SafeStr_6217 = null;
         }
         if(_SafeStr_5906)
         {
            _SafeStr_5906.dispose();
            _SafeStr_5906 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
      
      private function getCategoryContainer(param1:_SafeCls_1828, param2:int) : _SafeCls_1828
      {
         return _SafeCls_1828(param1.getChildByID(param2));
      }
      
      public function refresh(param1:_SafeCls_1828, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_1828 = null;
         Util.hideChildren(param1);
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc5_ = getCategoryContainer(param1,_loc4_);
            if(_loc5_ == null)
            {
               _loc5_ = createEntry(_loc4_);
               _loc5_.id = _loc4_;
               param1.addChild(_loc5_);
            }
            refreshEntry(_loc5_,param2[_loc4_]);
            _loc5_.y = _loc3_;
            _loc3_ += _loc5_.height + 5;
            _loc5_.visible = true;
            _loc4_++;
         }
         param1.height = Util.getLowestPoint(param1) > 0 ? Util.getLowestPoint(param1) + 5 : 0;
      }
      
      public function createEntry(param1:int) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_navigator.getXmlWindow("grs_promoted_room_category"));
         setProcedureAndId(_loc2_,param1,"enter_room_button",onEnterRoomButton);
         setProcedureAndId(_loc2_,param1,"leader_region",onLeaderRegion);
         setProcedureAndId(_loc2_,param1,"toggle_open_region",onToggleOpenRegion);
         _navigator.refreshButton(_loc2_,"navi_room_icon",true,null,0);
         return _loc2_;
      }
      
      private function getLocationAfter(param1:_SafeCls_1828, param2:String, param3:int = 3) : int
      {
         var _loc4_:_SafeCls_1728 = param1.findChildByName(param2);
         return _loc4_.x + _loc4_.width + param3;
      }
      
      private function setProcedureAndId(param1:_SafeCls_1828, param2:int, param3:String, param4:Function) : void
      {
         param1.findChildByName(param3).procedure = param4;
         param1.findChildByName(param3).id = param2;
      }
      
      public function refreshEntry(param1:_SafeCls_1828, param2:_SafeCls_4304) : void
      {
         var _loc4_:String = _navigator.getText("promotedroomcategory." + param2.code);
         param1.findChildByName("category_name_txt").caption = _loc4_;
         param1.findChildByName("category_header").width = param1.findChildByName("category_name_txt").width + 13;
         _navigator.registerParameter("navigator.promotedrooms.hidetopten","category",_loc4_);
         _navigator.registerParameter("navigator.promotedrooms.viewtopten","category",_loc4_);
         param1.findChildByName("open_txt").caption = _navigator.getText("navigator.promotedrooms.viewtopten");
         param1.findChildByName("close_txt").caption = _navigator.getText("navigator.promotedrooms.hidetopten");
         param1.findChildByName("room_name_txt").caption = param2.bestRoom.roomName;
         var _loc3_:_SafeCls_1728 = param1.findChildByName("leader_name_txt");
         _loc3_.caption = param2.bestRoom.showOwner ? param2.bestRoom.ownerName : "";
         _loc3_.x = getLocationAfter(param1,"leader_name_caption_txt",0);
         param1.findChildByName("arrow_down_icon").visible = param2.open;
         param1.findChildByName("arrow_right_icon").visible = !param2.open;
         param1.findChildByName("close_txt").visible = param2.open;
         param1.findChildByName("open_txt").visible = !param2.open;
         param1.findChildByName("arrow_down_icon").x = getLocationAfter(param1,"close_txt");
         param1.findChildByName("arrow_right_icon").x = getLocationAfter(param1,"open_txt");
         _SafeStr_6217.refreshUserCount(param2.bestRoom.maxUserCount,_SafeCls_1828(param1.findChildByName("enter_room_button")),param2.bestRoom.userCount,"${navigator.usercounttooltip.users}",222,35);
         refreshAvatarImage(param1,param2);
         param1.findChildByName("item_list").visible = param2.open;
         if(param2.open)
         {
            param1.findChildByName("item_list").height = param2.rooms.length * 17;
            _SafeStr_5906.content = param1;
            _SafeStr_5906.category = param2;
            _SafeStr_5906.refresh();
         }
         param1.height = param2.open ? Util.getLowestPoint(param1) + 3 : 90;
      }
      
      private function onEnterRoomButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_4304 = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = findCategory(param2);
            _navigator.data.roomSessionTags = new RoomSessionTags(_loc3_.code,"1");
            _navigator.goToPrivateRoom(_loc3_.bestRoom.flatId);
            _navigator.closeNavigator();
         }
      }
      
      private function onLeaderRegion(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_4304 = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = findCategory(param2);
            _navigator.trackGoogle("extendedProfile","navigator_promotedRoom");
            _navigator.send(new _SafeCls_2154(_loc3_.bestRoom.ownerId));
         }
      }
      
      private function onToggleOpenRegion(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_4304 = null;
         var _loc3_:_SafeCls_4304 = null;
         if(param1.type == "WME_CLICK")
         {
            while(_loc4_ < _navigator.data.promotedRooms.entries.length)
            {
               _loc5_ = _navigator.data.promotedRooms.entries[_loc4_];
               if(param2.id != _loc4_)
               {
                  _loc5_.open = false;
               }
               _loc4_++;
            }
            _loc3_ = findCategory(param2);
            _loc3_.toggleOpen();
            _navigator.mainViewCtrl.refresh();
         }
      }
      
      private function findCategory(param1:_SafeCls_1728) : _SafeCls_4304
      {
         return _navigator.data.promotedRooms.entries[param1.id];
      }
      
      private function refreshAvatarImage(param1:_SafeCls_1828, param2:_SafeCls_4304) : void
      {
         var _loc3_:_SafeCls_2270 = _SafeCls_2270(param1.findChildByName("avatar_image_widget"));
         var _loc4_:_SafeCls_2592 = _SafeCls_2592(_loc3_.widget);
         _loc4_.figure = param2.leaderFigure;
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
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_4304 = "_-x13"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_5906 = "_-DF"
 * @identifier _SafeStr_6217 = "_-i1I"
 */
