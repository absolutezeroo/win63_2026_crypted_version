package com.sulake.habbo.ui.widget.furniture.trophy
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetTrophyDataUpdateEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   
   public class TrophyFurniWidget extends RoomWidgetBase implements ITrophyFurniWidget
   {
      
      public static const VIEW_NIKO_SILVER:int = 10;
      
      public static const VIEW_NIKO_GOLD:int = 20;
      
      private var _name:String;
      
      private var _SafeStr_6343:String;
      
      private var _SafeStr_5626:String;
      
      private var _backgroundTheme:int = 0;
      
      private var _SafeStr_5128:_SafeCls_49;
      
      private var _SafeStr_4550:ITrophyView;
      
      private var _SafeStr_8455:int;
      
      public function TrophyFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:_SafeCls_49)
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
         return 16777215;
      }
      
      public function get frameTitle() : String
      {
         return localizations.getLocalization("widget.furni.trophy.title","Trophy");
      }
      
      public function get headerColor() : uint
      {
         return TrophyTheme.getHeaderColor(_backgroundTheme);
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
         param1.addEventListener("RWTDUE_TROPHY_DATA",onObjectUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWTDUE_TROPHY_DATA",onObjectUpdate);
      }
      
      private function onObjectUpdate(param1:RoomWidgetTrophyDataUpdateEvent) : void
      {
         _name = param1.name;
         _SafeStr_6343 = param1.date;
         _SafeStr_5626 = param1.message;
         _backgroundTheme = TrophyTheme.normalize(param1.color - 1);
         _SafeStr_8455 = param1.viewType;
         updateInterface();
      }
      
      private function updateInterface() : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
         }
         switch(_SafeStr_8455 - 10)
         {
            case 0:
            case 10:
               _SafeStr_4550 = new NikoTrophyView(this,_SafeStr_8455);
               break;
            default:
               _SafeStr_4550 = new TrophyView(this);
         }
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
