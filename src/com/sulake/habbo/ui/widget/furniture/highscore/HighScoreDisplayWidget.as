package com.sulake.habbo.ui.widget.furniture.highscore
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.object.data.HighScoreData;
   import com.sulake.habbo.room.object.data._SafeCls_3174;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_3964;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class HighScoreDisplayWidget extends RoomWidgetBase
   {
      
      public static const INVALID_ID:int = -1;
      
      private static const RELATIVE_OFFSET_X:int = -138;
      
      private static const RELATIVE_OFFSET_Y:int = -400;
      
      private static const SCORETYPE_ONE_PER_TEAM:int = 0;
      
      private static const SCORETYPE_AGGREGATED_WINS:int = 1;
      
      private static const SCORETYPE_ALWAYS_NEW_SCORE:int = 2;
      
      private static const CLEARTYPE_NEVER:int = 0;
      
      private static const CLEARTYPE_DAILY:int = 1;
      
      private static const CLEARTYPE_WEEKLY:int = 2;
      
      private static const CLEARTYPE_MONTHLY:int = 3;
      
      private static const SCORETYPE_LOCALIZATION_KEY_POSTFIX:Array = ["perteam","mostwins","classic","fastesttime","longesttime"];
      
      private static const CLEARTYPE_LOCALIZATION_KEY_POSTFIX:Array = ["alltime","daily","weekly","monthly"];
      
      private var _SafeStr_5437:_SafeCls_1828;
      
      private var _bubble:_SafeCls_3721;
      
      private var _SafeStr_7908:_SafeCls_1828;
      
      private var _SafeStr_6722:int = -1;
      
      private var _SafeStr_7566:int = -1;
      
      private var _SafeStr_7035:Point = new Point(0,0);
      
      public function HighScoreDisplayWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76 = null, param4:_SafeCls_85 = null)
      {
         super(param1,param2,param3,param4);
         _SafeCls_3964(param1).widget = this;
         _SafeStr_5437 = _SafeCls_1828(param2.createWindow("room_widget_highscore_background_container","",4,0,0,new Rectangle(0,0,10,10)));
         resizeRootContainerToDesktop();
         _SafeStr_5437.addEventListener("WE_PARENT_RESIZED",resizeRootContainerToDesktop);
      }
      
      private static function scoreToTime(param1:int, param2:int) : String
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc5_:Array = [60,60,24];
         if(param2 < 1 || param2 > _loc5_.length)
         {
            return param1 + "";
         }
         var _loc4_:String = "";
         _loc3_ = 0;
         while(_loc3_ < param2)
         {
            if(_loc3_ == param2 - 1)
            {
               _loc6_ = param1 + "";
            }
            else
            {
               _loc6_ = "" + param1 % _loc5_[_loc3_];
               param1 /= _loc5_[_loc3_];
            }
            if(_loc6_.length < 2 && _loc3_ < 2)
            {
               _loc6_ = "0" + _loc6_;
            }
            _loc4_ = _loc6_ + ":" + _loc4_;
            _loc3_++;
         }
         return _loc4_.substring(0,_loc4_.length - 1);
      }
      
      private function resizeRootContainerToDesktop(param1:_SafeCls_1884 = null) : void
      {
         _SafeStr_5437.width = _SafeStr_5437.desktop.width;
         _SafeStr_5437.height = _SafeStr_5437.desktop.height;
      }
      
      override public function get mainWindow() : _SafeCls_1728
      {
         return _SafeStr_5437;
      }
      
      override public function dispose() : void
      {
         if(_bubble != null)
         {
            destroyWindow();
         }
         _SafeStr_5437.removeEventListener("WE_PARENT_RESIZED",resizeRootContainerToDesktop);
         _SafeStr_5437.dispose();
         super.dispose();
      }
      
      public function open(param1:int, param2:int, param3:_SafeCls_3174) : void
      {
         var _loc4_:String = null;
         var _loc11_:String = null;
         var _loc7_:_SafeCls_1828 = null;
         var _loc6_:String = null;
         if(_bubble != null)
         {
            destroyWindow();
         }
         var _loc8_:Boolean = false;
         if(param3.clearType != -1 && param3.scoreType != -1)
         {
            _loc8_ = SCORETYPE_LOCALIZATION_KEY_POSTFIX[param3.scoreType].indexOf("time") >= 0;
            _loc4_ = _SafeCls_3964(_SafeStr_4574).container.localization.getLocalization("high.score.display.cleartype." + CLEARTYPE_LOCALIZATION_KEY_POSTFIX[param3.clearType]);
            _loc11_ = _SafeCls_3964(_SafeStr_4574).container.localization.getLocalization("high.score.display.scoretype." + SCORETYPE_LOCALIZATION_KEY_POSTFIX[param3.scoreType]);
            _SafeCls_3964(_SafeStr_4574).container.localization.registerParameter("high.score.display.caption","cleartype",_loc4_);
            _SafeCls_3964(_SafeStr_4574).container.localization.registerParameter("high.score.display.caption","scoretype",_loc11_);
         }
         _SafeStr_6722 = param2;
         _SafeStr_7566 = param1;
         createWindow();
         if(!_SafeStr_7908)
         {
            _SafeCls_51.log("ERROR: \'entry_template\' could not found from high score display\'s window XML");
            return;
         }
         var _loc9_:ITextWindow = ITextWindow(_bubble.findChildByName("score_header"));
         _loc9_.caption = _SafeCls_3964(_SafeStr_4574).container.localization.getLocalization(_loc8_ ? "high.score.display.time.header" : "high.score.display.score.header");
         _loc9_.invalidate();
         var _loc10_:IItemListWindow = IItemListWindow(_bubble.findChildByName("entries"));
         for each(var _loc5_ in param3.entries)
         {
            _loc7_ = _SafeCls_1828(_SafeStr_7908.clone());
            _loc7_.getChildByName("usernames").caption = getUserNameList(_loc5_.users);
            _loc6_ = _loc8_ ? (_loc5_.score >= 3600 ? scoreToTime(_loc5_.score,3) : scoreToTime(_loc5_.score,2)) : _loc5_.score.toString();
            _loc7_.getChildByName("score").caption = _loc6_;
            _loc10_.addListItem(_loc7_);
         }
         _loc10_.invalidate();
      }
      
      private function getUserNameList(param1:Array) : String
      {
         var _loc2_:String = "";
         for each(var _loc3_ in param1)
         {
            _loc2_ = _loc2_ + _loc3_ + ", ";
         }
         return _loc2_.substr(0,_loc2_.length - 2);
      }
      
      public function setRelativePositionToRoomObjectAt(param1:int, param2:int) : void
      {
         if(!_bubble)
         {
            return;
         }
         _bubble.x = param1 + -138;
         _bubble.y = param2 + -400;
      }
      
      private function createWindow() : void
      {
         var _loc1_:_SafeCls_3721 = _SafeCls_3721(windowManager.buildFromXML(XML(assets.getAssetByName("high_score_display_xml").content)));
         _SafeStr_7908 = _SafeCls_1828(_loc1_.findChildByName("entry_template"));
         IItemListWindow(_loc1_.findChildByName("entries")).removeListItem(_SafeStr_7908);
         _bubble = _loc1_;
         _bubble.x = _SafeStr_7035.x;
         _bubble.y = _SafeStr_7035.y;
         _SafeStr_5437.addChild(_loc1_);
      }
      
      private function destroyWindow() : void
      {
         _SafeStr_5437.removeChild(_bubble);
         _SafeStr_7035.x = _bubble.x;
         _SafeStr_7035.y = _bubble.y;
         _bubble.dispose();
         _bubble = null;
         _SafeStr_6722 = -1;
         _SafeStr_7566 = -1;
      }
      
      public function get isOpen() : Boolean
      {
         return _bubble != null && Boolean(_bubble.visible);
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get roomObjId() : int
      {
         return _SafeStr_7566;
      }
      
      public function close() : void
      {
         destroyWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3174 = "_-81N"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafeCls_3964 = "_-E1i"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_5437 = "_-11h"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_7035 = "_-V1j"
 * @identifier _SafeStr_7566 = "_-D2F"
 * @identifier _SafeStr_7908 = "_-A1B"
 */
