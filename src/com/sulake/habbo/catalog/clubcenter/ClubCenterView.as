package com.sulake.habbo.catalog.clubcenter
{
   import _SafePkg_1731._SafeCls_2820;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.IRoomPreviewerWidget;
   import flash.display.BitmapData;
   
   public class ClubCenterView implements _SafeCls_67
   {
      
      private var _SafeStr_4593:HabboClubCenter;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4549:IRoomPreviewerWidget;
      
      private var _SafeStr_5551:String;
      
      public function ClubCenterView(param1:HabboClubCenter, param2:_SafeCls_63, param3:String)
      {
         super();
         _SafeStr_4593 = param1;
         _window = param2.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("club_center_xml").content)) as _SafeCls_1828;
         if(!container)
         {
            return;
         }
         if(!_SafeStr_4593.isKickbackEnabled())
         {
            removeElement("special_breakdown_link");
            removeElement("special_content");
            removeElement("special_content_postit");
            container.invalidate();
         }
         else
         {
            setElementVisibility("special_amount_icon",false);
            setElementVisibility("special_amount_title",false);
            setElementVisibility("special_amount_content",false);
            setElementVisibility("special_breakdown_link",false);
            setElementVisibility("special_time_content",false);
         }
         setElementVisibility("btn_earn",false);
         _SafeStr_4593.getOffers();
         _window.center();
         _window.addEventListener("WE_RELOCATE",onRelocate);
         _SafeStr_5551 = param3;
         _SafeStr_4549 = _SafeCls_2270(_window.findChildByName("avatar")).widget as IRoomPreviewerWidget;
         var _loc4_:_SafeCls_1793 = _SafeStr_4593.avatarRenderManager.createAvatarImage(param3,"h",null,this);
         if(_loc4_)
         {
            _loc4_.setDirection("full",4);
            _SafeStr_4549.showPreview(_loc4_.getCroppedImage("full"));
         }
         container.procedure = onInput;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.removeEventListener("WE_RELOCATE",onRelocate);
            _window.dispose();
            _window = null;
         }
         _SafeStr_4593 = null;
      }
      
      public function dataReceived(param1:_SafeCls_2820, param2:_SafeCls_2006, param3:int, param4:BitmapData) : void
      {
         var _loc7_:int = 0;
         var _loc6_:_SafeCls_2013 = null;
         var _loc9_:String = _SafeStr_4593.resolveClubStatus();
         setElementText("status_title","${hccenter.status." + _loc9_ + "}");
         if(!param1 || !param2)
         {
            setElementVisibility("gift_content",false);
            setElementVisibility("special_container",false);
            return;
         }
         setElementVisibility("gift_content",true);
         var _loc5_:String = getLocalization("hccenter.status." + _loc9_ + ".info");
         _loc5_ = _loc5_.replace("%timeleft%",formatMinutes(param2.minutesUntilExpiration));
         _loc5_ = _loc5_.replace("%joindate%",param1.firstSubscriptionDate);
         _loc5_ = _loc5_.replace("%streakduration%",formatDays(param1.currentHcStreak));
         setElementText("status_info",_loc5_);
         var _loc8_:_SafeCls_2133 = container.findChildByName("hc_badge") as _SafeCls_2133;
         if(_loc8_ && param4)
         {
            _loc8_.bitmap = param4;
         }
         if(_SafeStr_4593.isKickbackEnabled())
         {
            if(param1.timeUntilPayday < 60)
            {
               setElementText("special_time_content",getLocalization("hccenter.special.time.soon"));
            }
            else
            {
               setElementText("special_time_content",formatMinutes(param1.timeUntilPayday));
            }
            setElementVisibility("special_time_content",true);
            _loc7_ = param1.creditRewardForMonthlySpent + param1.creditRewardForStreakBonus;
            if(_loc7_ > 0)
            {
               setElementVisibility("special_amount_icon",true);
               setElementVisibility("special_amount_title",true);
               setElementVisibility("special_amount_content",true);
               setElementVisibility("special_breakdown_link",true);
               setElementText("special_amount_content",getLocalization("hccenter.special.sum").replace("%credits%",_loc7_));
            }
         }
         _loc6_ = container.findChildByName("btn_gift") as _SafeCls_2013;
         if(_loc9_ == "active" && param3 > 0)
         {
            if(_loc6_)
            {
               _loc6_.caption = "${hccenter.btn.gifts.redeem}";
            }
            setElementText("gift_info",getLocalization("hccenter.unclaimedgifts").replace("%unclaimedgifts%",param3));
         }
         else
         {
            if(_loc6_)
            {
               _loc6_.caption = "${hccenter.btn.gifts.view}";
            }
            setElementText("gift_info",getLocalization("hccenter.gift.info"));
         }
         _loc6_ = container.findChildByName("btn_buy") as _SafeCls_2013;
         if(_loc9_ == "active")
         {
            if(_loc6_)
            {
               _loc6_.caption = "${hccenter.btn.extend}";
            }
         }
         else if(_loc6_)
         {
            _loc6_.caption = "${hccenter.btn.buy}";
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc2_:_SafeCls_1793 = null;
         if(param1 == _SafeStr_5551)
         {
            _loc2_ = _SafeStr_4593.avatarRenderManager.createAvatarImage(_SafeStr_5551,"h",null,this);
            _loc2_.setDirection("full",4);
            _SafeStr_4549.showPreview(_loc2_.getCroppedImage("full"));
         }
      }
      
      private function onInput(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK" || !_SafeStr_4593)
         {
            return;
         }
         param1.stopImmediatePropagation();
         param1.stopPropagation();
         switch(param2.name)
         {
            case "header_button_close":
               _SafeStr_4593.removeView();
               return;
            case "special_infolink":
               _SafeStr_4593.openPaydayHelpPage();
               break;
            case "special_breakdown_link":
               _SafeStr_4593.showPaydayBreakdownView();
               break;
            case "general_infolink":
               _SafeStr_4593.openHelpPage();
               break;
            case "btn_gift":
               _SafeStr_4593.openClubGiftPage();
               break;
            case "btn_buy":
               _SafeStr_4593.openPurchasePage();
               break;
            case "btn_earn":
               if(_SafeStr_4593.offerCenter)
               {
                  _SafeStr_4593.offerCenter.showVideo();
               }
               break;
            default:
               return;
         }
      }
      
      private function onRelocate(param1:_SafeCls_1884) : void
      {
         _SafeStr_4593.removeBreakdown();
      }
      
      private function get container() : _SafeCls_1828
      {
         return _window;
      }
      
      private function setElementText(param1:String, param2:String) : void
      {
         if(!container)
         {
            return;
         }
         var _loc3_:ITextWindow = container.findChildByName(param1) as ITextWindow;
         if(_loc3_)
         {
            _loc3_.text = param2;
         }
      }
      
      private function setElementVisibility(param1:String, param2:Boolean) : void
      {
         if(!container)
         {
            return;
         }
         var _loc3_:_SafeCls_1728 = container.findChildByName(param1);
         if(_loc3_)
         {
            _loc3_.visible = param2;
         }
      }
      
      public function getSpecialCalloutAnchor() : _SafeCls_1728
      {
         return container ? container.findChildByName("special_content_postit") : null;
      }
      
      private function removeElement(param1:*) : void
      {
         if(!container)
         {
            return;
         }
         var _loc3_:_SafeCls_1728 = container.findChildByName(param1);
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = _loc3_.parent as _SafeCls_1828;
         _loc2_.removeChild(_loc3_);
      }
      
      private function getLocalization(param1:String) : String
      {
         if(!_SafeStr_4593 || !_SafeStr_4593.localization)
         {
            return "";
         }
         return _SafeStr_4593.localization.getLocalization(param1,param1);
      }
      
      public function formatMinutes(param1:int) : String
      {
         return FriendlyTime.getShortFriendlyTime(_SafeStr_4593.localization,param1 * 60);
      }
      
      public function formatDays(param1:int) : String
      {
         return FriendlyTime.getShortFriendlyTime(_SafeStr_4593.localization,param1 * 86400);
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4593 == null;
      }
      
      public function setVideoOfferButtonVisibility(param1:Boolean, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1728 = _window.findChildByName("btn_earn");
         if(_loc3_)
         {
            _loc3_.visible = param1;
            if(param2)
            {
               _loc3_.enable();
               _loc3_.alpha = 0;
            }
            else
            {
               _loc3_.disable();
               _loc3_.alpha = 51;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2820 = "_-1K"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5551 = "_-F2b"
 */
