package com.sulake.habbo.ui.widget.furniture.trophy
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetAchievementResolutionTrophyDataUpdateEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   
   public class AchievementResolutionTrophyFurniWidget extends RoomWidgetBase implements ITrophyFurniWidget
   {
      
      private var _name:String;
      
      private var _SafeStr_6343:String;
      
      private var _SafeStr_5626:String;
      
      private var _frameTitle:String;
      
      private var _headerColor:uint = TrophyTheme.getHeaderColor(0);
      
      private var _backgroundTheme:int = 0;
      
      private var _backgroundColor:uint = 16777215;
      
      private var _SafeStr_5128:_SafeCls_49;
      
      private var _SafeStr_4550:ITrophyView;
      
      private var _SafeStr_8455:int;
      
      public function AchievementResolutionTrophyFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:_SafeCls_49)
      {
         super(param1,param2,param3,param4);
         _SafeStr_5128 = param5;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get date() : String
      {
         return _SafeStr_6343;
      }
      
      public function get message() : String
      {
         return _SafeStr_5626;
      }
      
      public function get color() : int
      {
         return _backgroundColor;
      }
      
      public function get frameTitle() : String
      {
         return _frameTitle;
      }
      
      public function get headerColor() : uint
      {
         return _headerColor;
      }
      
      public function get backgroundTheme() : int
      {
         return _backgroundTheme;
      }
      
      public function get configuration() : _SafeCls_49
      {
         return _SafeStr_5128;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _SafeStr_5128 = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWARTDUE_TROPHY_DATA",onObjectUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWARTDUE_TROPHY_DATA",onObjectUpdate);
      }
      
      private function onObjectUpdate(param1:RoomWidgetAchievementResolutionTrophyDataUpdateEvent) : void
      {
         _name = param1.name;
         _SafeStr_6343 = param1.date;
         _SafeStr_5626 = param1.message;
         _SafeStr_8455 = param1.viewType;
         _backgroundTheme = TrophyTheme.normalize(param1.backgroundTheme >= 0 ? param1.backgroundTheme : int(param1.color) - 1);
         _frameTitle = param1.frameTitle != "" ? param1.frameTitle : localizations.getLocalization("widget.furni.trophy.title","Trophy");
         _headerColor = param1.headerColor != 0 ? param1.headerColor : TrophyTheme.getHeaderColor(_backgroundTheme);
         _backgroundColor = param1.backgroundColor != 0 ? param1.backgroundColor : 16777215;
         updateInterface();
      }
      
      private function updateInterface() : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
         }
         var _loc1_:int = _SafeStr_8455;
         _SafeStr_4550 = new TrophyView(this);
         _SafeStr_4550.showInterface();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5128 = "_-f1i"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_6343 = "_-g1S"
 * @identifier _SafeStr_8455 = "_-WM"
 */
