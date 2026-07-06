package com.sulake.habbo.catalog.clubcenter
{
   import _SafePkg_1731._SafeCls_2820;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class ClubSpecialInfoBubbleView
   {
      
      private static const MARGIN:int = 8;
      
      private var _SafeStr_4556:_SafeCls_2820;
      
      private var _SafeStr_4593:HabboClubCenter;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6467:Timer;
      
      public function ClubSpecialInfoBubbleView(param1:HabboClubCenter, param2:_SafeCls_63, param3:_SafeCls_2820, param4:_SafeCls_1728)
      {
         super();
         _SafeStr_4556 = param3;
         _SafeStr_4593 = param1;
         _window = param2.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("club_center_special_info_xml").content)) as _SafeCls_1828;
         if(!_window)
         {
            return;
         }
         _window.procedure = onInput;
         positionWindow(param4);
         setElementText("info_creditsspent",getLocalization("hccenter.breakdown.creditsspent").replace("%credits%",_SafeStr_4556.totalCreditsSpent));
         var _loc6_:int = _SafeStr_4556.kickbackPercentage * 100;
         setElementText("info_factor",getLocalization("hccenter.breakdown.paydayfactor").replace("%percent%",_loc6_).replace("%multiplier%",_SafeStr_4556.kickbackPercentage));
         _loc6_ = _SafeStr_4556.kickbackPercentage * 100;
         var _loc5_:String = _SafeStr_4593.localization.getLocalization("hccenter.breakdown.paydayfactor.percent");
         if(_loc5_ && _loc5_.length > 0)
         {
            _loc5_ = _loc5_.replace("%percent%",_loc6_).replace("%multiplier%",_SafeStr_4556.kickbackPercentage);
         }
         else
         {
            _loc5_ = getLocalization("hccenter.breakdown.paydayfactor").replace("%percent%",_SafeStr_4556.kickbackPercentage);
         }
         setElementText("info_factor",_loc5_);
         setElementText("info_streakbonus",getLocalization("hccenter.breakdown.streakbonus").replace("%credits%",_SafeStr_4556.creditRewardForStreakBonus));
         var _loc8_:Number = int((_SafeStr_4556.kickbackPercentage * _SafeStr_4556.totalCreditsSpent + _SafeStr_4556.creditRewardForStreakBonus) * 100) / 100;
         var _loc7_:int = int((_SafeStr_4556.creditRewardForMonthlySpent + _SafeStr_4556.creditRewardForStreakBonus) * 100) / 100;
         setElementText("info_total",getLocalization("hccenter.breakdown.total").replace("%credits%",_loc7_).replace("%actual%",_loc8_));
         _window.activate();
         _SafeStr_6467 = new Timer(80,1);
         _SafeStr_6467.addEventListener("timer",onTimerEvent);
         _SafeStr_6467.start();
         if(_SafeStr_4593.stage)
         {
            _SafeStr_4593.stage.addEventListener("click",onStageClick);
         }
      }
      
      private function onTimerEvent(param1:TimerEvent) : void
      {
         _SafeStr_6467.stop();
         _SafeStr_6467.removeEventListener("timer",onTimerEvent);
         _SafeStr_6467 = null;
         _window.activate();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4593 && _SafeStr_4593.stage)
         {
            _SafeStr_4593.stage.removeEventListener("click",onStageClick);
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_4593 = null;
      }
      
      private function onInput(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_DOWN" || !_SafeStr_4593)
         {
            return;
         }
         param1.stopImmediatePropagation();
         var _loc3_:String = param2.name;
         if("special_infolink" === _loc3_)
         {
            _SafeStr_4593.openPaydayHelpPage();
         }
         _SafeStr_4593.removeBreakdown();
      }
      
      private function onStageClick(param1:MouseEvent) : void
      {
         if(_SafeStr_4593)
         {
            _SafeStr_4593.removeBreakdown();
         }
      }
      
      private function positionWindow(param1:_SafeCls_1728) : void
      {
         if(!param1 || !_window || !_SafeStr_4593 || !_SafeStr_4593.stage)
         {
            return;
         }
         var _loc2_:Point = new Point();
         param1.getGlobalPosition(_loc2_);
         if(_SafeStr_4593.stage.stageWidth < _loc2_.x + param1.width + _window.width + 8 && _loc2_.x > _window.width + 8)
         {
            (_window as _SafeCls_3721).direction = "right";
            _loc2_.x -= _window.width + 8;
         }
         else
         {
            _loc2_.x += param1.width + 8;
         }
         _loc2_.y += param1.height * 0.5 - _window.height * 0.5;
         _window.position = _loc2_;
      }
      
      private function setElementText(param1:String, param2:String) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc3_:ITextWindow = _window.findChildByName(param1) as ITextWindow;
         if(_loc3_)
         {
            _loc3_.text = param2;
         }
      }
      
      private function getLocalization(param1:String) : String
      {
         if(!_SafeStr_4593 || !_SafeStr_4593.localization)
         {
            return "";
         }
         return _SafeStr_4593.localization.getLocalization(param1,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2820 = "_-1K"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6467 = "_-9n"
 */
