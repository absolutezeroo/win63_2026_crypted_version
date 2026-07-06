package com.sulake.habbo.moderation
{
   import _SafePkg_2384._SafeCls_2670;
   import _SafePkg_2384._SafeCls_2387;
   import _SafePkg_1992._SafeCls_4131;
   import _SafePkg_2231._SafeCls_3400;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class UserInfoCtrl implements _SafeCls_47, _SafeCls_3833
   {
      
      private static const secsInMinute:int = 60;
      
      private static const secsInHour:int = 3600;
      
      private static const secsInDay:int = 86400;
      
      private static const secsInYear:int = 31536000;
      
      private var _callerFrame:_SafeCls_2110;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_7643:_SafeCls_3400;
      
      private var _SafeStr_4556:_SafeCls_4131;
      
      private var _SafeStr_6883:_SafeCls_1828;
      
      private var _openToolsBelow:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6123:IssueHandler;
      
      public function UserInfoCtrl(param1:_SafeCls_2110, param2:ModerationManager, param3:_SafeCls_3400, param4:IssueHandler = null, param5:Boolean = false)
      {
         super();
         _callerFrame = param1;
         _main = param2;
         _SafeStr_7643 = param3;
         _openToolsBelow = param5;
         _SafeStr_6123 = param4;
      }
      
      public static function formatTime(param1:int) : String
      {
         if(param1 < 2 * 60)
         {
            return param1 + " secs ago";
         }
         if(param1 < 2 * 3600)
         {
            return Math.round(param1 / 60) + " mins ago";
         }
         if(param1 < 2 * 86400)
         {
            return Math.round(param1 / 3600) + " hours ago";
         }
         if(param1 < 2 * 31536000)
         {
            return Math.round(param1 / 86400) + " days ago";
         }
         return Math.round(param1 / 31536000) + " years ago";
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function load(param1:_SafeCls_1828, param2:int) : void
      {
         _SafeStr_6883 = param1;
         _SafeStr_5971 = param2;
         _SafeStr_4556 = null;
         refresh();
         _main.messageHandler.addUserInfoListener(this);
         _main.connection.send(new _SafeCls_2387(param2));
      }
      
      public function onUserInfo(param1:_SafeCls_4131) : void
      {
         if(param1.userId != _SafeStr_5971)
         {
            return;
         }
         _SafeStr_4556 = param1;
         refresh();
      }
      
      public function refresh() : void
      {
         if(_SafeStr_6883.disposed)
         {
            return;
         }
         var _loc1_:_SafeCls_1828 = prepare();
         if(_SafeStr_4556 == null)
         {
            _loc1_.findChildByName("fields").visible = false;
            _loc1_.findChildByName("loading_txt").visible = true;
            return;
         }
         _loc1_.findChildByName("fields").visible = true;
         _loc1_.findChildByName("loading_txt").visible = false;
         setTxt(_loc1_,"name_txt",_SafeStr_4556.userName);
         setTxt(_loc1_,"registered_txt",formatTime(_SafeStr_4556.registrationAgeInMinutes * 60));
         setTxt(_loc1_,"cfh_count_txt","" + _SafeStr_4556.cfhCount);
         setAlertTxt(_loc1_,"abusive_cfh_count_txt",_SafeStr_4556.abusiveCfhCount);
         setAlertTxt(_loc1_,"caution_count_txt",_SafeStr_4556.cautionCount);
         setAlertTxt(_loc1_,"ban_count_txt",_SafeStr_4556.banCount);
         setAlertTxt(_loc1_,"trading_lock_count_txt",_SafeStr_4556.tradingLockCount);
         setTxt(_loc1_,"trading_lock_expiry_txt",_SafeStr_4556.tradingExpiryDate,"No active lock");
         setTxt(_loc1_,"last_login_txt",formatTime(_SafeStr_4556.minutesSinceLastLogin * 60));
         setTxt(_loc1_,"online_txt",_SafeStr_4556.online ? "Yes" : "No");
         setTxt(_loc1_,"last_purchase_txt",_SafeStr_4556.lastPurchaseDate,"No purchases");
         setTxt(_loc1_,"email_address_txt",_SafeStr_4556.primaryEmailAddress,"No email found");
         setTxt(_loc1_,"id_bans_txt","" + _SafeStr_4556.identityRelatedBanCount);
         setTxt(_loc1_,"user_class_txt",_SafeStr_4556.userClassification,"-");
         setTxt(_loc1_,"last_sanction_time_txt",_SafeStr_4556.lastSanctionTime);
         if(_SafeStr_4556.sanctionAgeHours <= 48)
         {
            (_loc1_.findChildByName("last_sanction_time_txt") as ITextWindow).textColor = 255 * (48 - _SafeStr_4556.sanctionAgeHours) / 48 << 16;
         }
         if(_SafeStr_4556.primaryEmailAddress == "No identity")
         {
            _loc1_.findChildByName("modaction_but").disable();
         }
         _SafeCls_51.log("USER: " + _SafeStr_4556.userName + ", " + _SafeStr_4556.banCount + ", " + _SafeStr_4556.cautionCount);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _main.messageHandler.removeUserInfoListener(this);
         _callerFrame = null;
         _main = null;
         _SafeStr_4556 = null;
         _SafeStr_6883 = null;
      }
      
      private function prepare() : _SafeCls_1828
      {
         var _loc1_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_6883.findChildByName("user_info"));
         if(_loc1_ == null)
         {
            _loc1_ = _SafeCls_1828(_main.getXmlWindow("user_info"));
            _SafeStr_6883.addChild(_loc1_);
         }
         _loc1_.findChildByName("chatlog_but").procedure = onChatlogButton;
         _loc1_.findChildByName("roomvisits_but").procedure = onRoomVisitsButton;
         _loc1_.findChildByName("habboinfotool_but").procedure = onHabboInfoToolButton;
         _loc1_.findChildByName("message_but").procedure = onMessageButton;
         _loc1_.findChildByName("modaction_but").procedure = onModActionButton;
         _loc1_.findChildByName("view_caution_count_txt").procedure = onViewCautions;
         _loc1_.findChildByName("view_ban_count_txt").procedure = onViewBans;
         _loc1_.findChildByName("view_trading_lock_count_txt").procedure = onViewTradingLocks;
         _loc1_.findChildByName("view_id_bans_txt").procedure = onViewIDBans;
         return _loc1_;
      }
      
      private function setAlertTxt(param1:_SafeCls_1828, param2:String, param3:int) : void
      {
         var _loc5_:_SafeCls_1728 = param1.findChildByName(param2);
         var _loc4_:_SafeCls_1728 = param1.findChildByName("view_" + param2);
         if(_loc4_ != null)
         {
            _loc4_.visible = param3 > 0;
         }
         _loc5_.caption = "" + param3;
      }
      
      private function setTxt(param1:_SafeCls_1828, param2:String, param3:String, param4:String = "") : void
      {
         var _loc5_:_SafeCls_1728 = ITextWindow(param1.findChildByName(param2));
         if(!param3 || param3.length == 0)
         {
            _loc5_.caption = param4;
         }
         else
         {
            _loc5_.caption = param3;
         }
      }
      
      private function onChatlogButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("chatLog");
         _main.windowTracker.show(new ChatlogCtrl(new _SafeCls_2670(_SafeStr_4556.userId),_main,5,_SafeStr_4556.userId),_callerFrame,_openToolsBelow,false,true);
      }
      
      private function onRoomVisitsButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new RoomVisitsCtrl(_main,_SafeStr_4556.userId),_callerFrame,_openToolsBelow,false,true);
      }
      
      private function onHabboInfoToolButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("openInfoTool");
         _main.openHkPage("habboinfotool.url",_SafeStr_4556.userName);
      }
      
      private function onMessageButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("openSendMessage");
         _main.windowTracker.show(new SendMsgsCtrl(_main,_SafeStr_4556.userId,_SafeStr_4556.userName,_SafeStr_7643),_callerFrame,_openToolsBelow,false,true);
      }
      
      private function onModActionButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("openModAction");
         _main.windowTracker.show(new ModActionCtrl(_main,_SafeStr_4556.userId,_SafeStr_4556.userName,_SafeStr_7643,this),_callerFrame,_openToolsBelow,false,true);
      }
      
      private function onViewCautions(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("viewCautions");
         showModeratorLog();
      }
      
      private function onViewBans(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("viewBans");
         showModeratorLog();
      }
      
      private function onViewTradingLocks(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("viewTradingLocks");
         showModeratorLog();
      }
      
      private function onViewIDBans(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("viewIdentityInfo");
         showIdentityInformation();
      }
      
      private function showModeratorLog() : void
      {
         _main.openHkPage("moderatoractionlog.url",_SafeStr_4556.userName);
      }
      
      private function showIdentityInformation() : void
      {
         _main.openHkPage("identityinformationtool.url","" + _SafeStr_4556.identityId);
      }
      
      internal function logEvent(param1:String, param2:String) : void
      {
         if(_main != null)
         {
            _main.logEvent(param1,param2);
         }
      }
      
      internal function trackAction(param1:String) : void
      {
         if(_SafeStr_6123 == null || _SafeStr_6123.disposed)
         {
            _main.trackGoogle("userInfo_" + param1);
         }
         else if(this == _SafeStr_6123.callerUserInfo)
         {
            _SafeStr_6123.trackAction("callerUserInfo_" + param1);
         }
         else if(this == _SafeStr_6123.reportedUserInfo)
         {
            _SafeStr_6123.trackAction("reportedUserInfo_" + param1);
         }
         else
         {
            _SafeStr_6123.trackAction("userInfo_" + param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2387 = "_-y5"
 * @identifier _SafeCls_2670 = "_-vY"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafeCls_3833 = "_-7w"
 * @identifier _SafeCls_4131 = "_-Oy"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6123 = "_-rd"
 * @identifier _SafeStr_6883 = "_-U1p"
 * @identifier _SafeStr_7643 = "_-Y15"
 */
