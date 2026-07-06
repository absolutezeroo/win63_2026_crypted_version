package com.sulake.habbo.navigator
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_2008._SafeCls_3308;
   import _SafePkg_1789._SafeCls_2154;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.utils._SafeCls_3877;
   
   public class RoomPopupCtrl extends PopupCtrl
   {
      
      private var _details:_SafeCls_1828;
      
      private var _SafeStr_4741:_SafeCls_2172;
      
      private var _SafeStr_6391:TagRenderer;
      
      private var _navigator:_SafeCls_94;
      
      private var _SafeStr_6620:GuildInfoCtrl;
      
      public function RoomPopupCtrl(param1:_SafeCls_94, param2:int, param3:int)
      {
         super(HabboNavigator(param1),param2,param3,"grs_guest_room_details_long");
         _navigator = param1;
         _SafeStr_6391 = new TagRenderer(param1,hideInstantly);
         _SafeStr_6620 = new GuildInfoCtrl(_navigator);
      }
      
      public function set room(param1:_SafeCls_2172) : void
      {
         _SafeStr_4741 = param1;
      }
      
      override public function refreshContent(param1:_SafeCls_1828) : void
      {
         if(_details == null)
         {
            _details = _SafeCls_1828(param1.findChildByName("details_container"));
         }
         _details.visible = true;
         _SafeStr_6391.useHashTags = true;
         Util.hideChildren(_details);
         _SafeStr_6620.refresh(_details,_SafeStr_4741);
         refreshRoomName(_details,_SafeStr_4741);
         refreshOwnerName();
         refreshTextWithCaption("roomctg",_details,getRoomCtg(_SafeStr_4741.categoryId));
         refreshRoomDesc(_details,_SafeStr_4741);
         refreshExtraCont();
         refreshEventInfo(_SafeStr_4741);
         refreshRoomSettings();
         refreshInfo(_details,"trading_allowed",_SafeStr_4741.tradeMode == 2);
         refreshInfo(_details,"doormode_doorbell",_SafeStr_4741.doorMode == 1);
         refreshInfo(_details,"doormode_password",_SafeStr_4741.doorMode == 2);
         refreshInfo(_details,"doormode_invisible",_SafeStr_4741.doorMode == 3);
         Util.moveChildrenToColumn(_details,["guild_info","roomname","roomctg_cont","roomowner_cont","roomdesc","extra_cont","doormode_doorbell","doormode_password","doormode_invisible","trading_allowed","eventinfo_cont","roomsettings_cont"],0,0);
         _details.findChildByName("guild_info").x = 2;
         _details.height = Util.getLowestPoint(_details);
      }
      
      private function refreshOwnerName() : void
      {
         var _loc1_:ITextWindow = ITextWindow(_details.findChildByName("roomowner"));
         var _loc2_:IRegionWindow = IRegionWindow(_details.findChildByName("roomowner_cont"));
         _loc2_.procedure = onOwnerName;
         _loc1_.caption = _SafeStr_4741.showOwner ? _SafeStr_4741.ownerName : "";
         _loc2_.visible = _SafeStr_4741.showOwner && _SafeStr_4741.ownerName != "" && _SafeStr_4741.ownerName != "-";
         _SafeCls_3877.setUserInfoState(false,_loc2_);
         Util.layoutChildrenInArea(_loc2_,1000,10,2);
      }
      
      private function refreshRoomSettings() : void
      {
         var _loc2_:IRegionWindow = null;
         var _loc1_:ITextWindow = null;
         _loc2_ = IRegionWindow(_details.findChildByName("roomsettings_cont"));
         _loc1_ = ITextWindow(_details.findChildByName("roomsettings"));
         _loc2_.procedure = onRoomSettings;
         _loc2_.visible = _navigator.sessionData.userId == _SafeStr_4741.ownerId;
         Util.layoutChildrenInArea(_loc2_,1000,10,2);
      }
      
      private function refreshExtraCont() : void
      {
         var _loc1_:_SafeCls_1828 = _SafeCls_1828(_details.findChildByName("extra_cont"));
         Util.hideChildren(_loc1_);
         _SafeStr_6391.refreshTags(_loc1_,_SafeStr_4741.tags);
         if(_SafeStr_4741.score > 0)
         {
            refreshTextWithCaption("rating",_loc1_,"" + _SafeStr_4741.score);
            _loc1_.findChildByName("rating_cont").visible = true;
         }
         if(Util.hasVisibleChildren(_loc1_))
         {
            Util.moveChildrenToColumn(_loc1_,["tags","startedat_cont","rating_cont"],0,3);
            _loc1_.height = Util.getLowestPoint(_loc1_) + 4;
            _loc1_.visible = true;
         }
      }
      
      private function refreshEventInfo(param1:_SafeCls_2172) : void
      {
         if(param1.roomAdName == null || param1.roomAdName.length == 0)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_details.findChildByName("eventinfo_cont"));
         Util.hideChildren(_loc2_);
         var _loc4_:ITextWindow = ITextWindow(_loc2_.findChildByName("eventinfo_name"));
         var _loc7_:ITextWindow = ITextWindow(_loc2_.findChildByName("eventinfo_desc"));
         var _loc3_:ITextWindow = ITextWindow(_loc2_.findChildByName("eventinfo_expirationtime"));
         var _loc6_:ITextWindow = ITextWindow(_loc2_.findChildByName("eventinfo.caption"));
         _loc4_.caption = param1.roomAdName;
         _loc7_.caption = param1.roomAdDescription;
         _loc3_.caption = FriendlyTime.getFriendlyTime(_navigator.localization,param1.roomAdExpiresInMin * 60);
         _loc7_.height = _loc7_.textHeight + 10;
         _loc3_.y = _loc7_.y + _loc7_.height;
         _loc2_.height = _loc4_.height + _loc7_.height + _loc3_.height + 20;
         var _loc5_:_SafeCls_1828 = _loc2_.findChildByName("eventinfo_child_container") as _SafeCls_1828;
         _loc5_.x = _loc6_.textWidth + 5;
         _loc5_.height = Util.getLowestPoint(_loc5_) + 5;
         _loc2_.visible = true;
         _loc6_.visible = true;
         _loc5_.visible = true;
      }
      
      private function refreshRoomName(param1:_SafeCls_1828, param2:_SafeCls_2172) : void
      {
         var _loc3_:ITextWindow = ITextWindow(param1.getChildByName("roomname"));
         _loc3_.visible = true;
         _loc3_.text = param2.roomName;
         _loc3_.height = _loc3_.textHeight + 3;
      }
      
      private function refreshRoomDesc(param1:_SafeCls_1828, param2:_SafeCls_2172) : void
      {
         if(param2.description == "")
         {
            return;
         }
         var _loc4_:ITextWindow = ITextWindow(param1.getChildByName("roomdesc"));
         _loc4_.text = param2.description;
         _loc4_.height = _loc4_.textHeight + 10;
         _loc4_.y = Util.getLowestPoint(param1);
         _loc4_.visible = true;
      }
      
      private function refreshTextWithCaption(param1:String, param2:_SafeCls_1828, param3:String) : void
      {
         var _loc5_:_SafeCls_1828 = _SafeCls_1828(param2.findChildByName(param1 + "_cont"));
         _loc5_.visible = true;
         var _loc6_:ITextWindow = ITextWindow(_loc5_.getChildByName(param1));
         var _loc4_:ITextWindow = ITextWindow(_loc5_.getChildByName(param1 + ".caption"));
         _loc6_.text = param3;
         Util.moveChildrenToRow(_loc5_,[param1 + ".caption",param1],_loc4_.x,0,2);
      }
      
      private function refreshInfo(param1:_SafeCls_1828, param2:String, param3:Boolean) : void
      {
         if(!param3)
         {
            return;
         }
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(param1.findChildByName(param2));
         _loc4_.visible = true;
         navigator.refreshButton(_loc4_,param2,true,null,0);
      }
      
      private function getEventCtg(param1:int) : String
      {
         var _loc3_:String = "roomevent_type_" + param1;
         var _loc2_:String = navigator.getText(_loc3_);
         return _loc2_ == null ? "" : _loc2_;
      }
      
      private function getRoomCtg(param1:int) : String
      {
         for each(var _loc2_ in navigator.data.allCategories)
         {
            if(_loc2_.nodeId == param1)
            {
               return _loc2_.nodeName;
            }
         }
         return "";
      }
      
      private function onOwnerName(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         _SafeCls_3877.onEntry(param1,param2);
         if(param1.type == "WME_CLICK")
         {
            _navigator.trackGoogle("extendedProfile","navigator_roomPopup");
            _navigator.send(new _SafeCls_2154(_SafeStr_4741.ownerId));
            this.hideInstantly();
         }
      }
      
      private function onRoomSettings(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.trackGoogle("roomInfo","editRoomSettings");
            _navigator.roomSettingsCtrl.startRoomSettingsEditFromNavigator(_SafeStr_4741.flatId,_SafeStr_4741.habboGroupId);
            this.hideInstantly();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_3308 = "_-P2p"
 * @identifier _SafeCls_3877 = "_-i1G"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4741 = "_-O1a"
 * @identifier _SafeStr_6391 = "_-U2h"
 * @identifier _SafeStr_6620 = "_-tK"
 */
