package com.sulake.habbo.moderation
{
   import _SafePkg_2384._SafeCls_2383;
   import _SafePkg_1992._SafeCls_4105;
   import _SafePkg_1992._SafeCls_4221;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RoomVisitsCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private static var ROOM_ROW_POOL_MAX_SIZE:int = 200;
      
      private static var ROOM_ROW_POOL:Array = [];
      
      private var _main:ModerationManager;
      
      private var _frame:_SafeCls_2110;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _SafeStr_5971:int;
      
      private var _rooms:Array;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6091:_SafeCls_1828;
      
      private var _SafeStr_5526:Timer;
      
      private var _SafeStr_7324:Array = [];
      
      public function RoomVisitsCtrl(param1:ModerationManager, param2:int)
      {
         super();
         _main = param1;
         _SafeStr_5971 = param2;
      }
      
      public static function getFormattedTime(param1:int, param2:int) : String
      {
         return padToTwoDigits(param1) + ":" + padToTwoDigits(param2);
      }
      
      public static function padToTwoDigits(param1:int) : String
      {
         return param1 < 10 ? "0" + param1 : "" + param1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _SafeStr_5526 = new Timer(300,1);
         _SafeStr_5526.addEventListener("timer",onResizeTimer);
         _main.messageHandler.addRoomVisitsListener(this);
         _main.connection.send(new _SafeCls_2383(_SafeStr_5971));
         _frame = _SafeCls_2110(_main.getXmlWindow("roomvisits_frame"));
         _SafeStr_4652 = IItemListWindow(_frame.findChildByName("visits_list"));
         _SafeStr_6091 = _SafeStr_4652.getListItemAt(0) as _SafeCls_1828;
         _SafeStr_4652.removeListItems();
         _frame.procedure = onWindow;
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
      }
      
      public function onRoomVisits(param1:_SafeCls_4105) : void
      {
         if(param1.userId != _SafeStr_5971)
         {
            return;
         }
         if(_disposed)
         {
            return;
         }
         this._rooms = param1.rooms;
         _frame.caption = "Room visits: " + param1.userName;
         populate();
         onResizeTimer(null);
         _frame.visible = true;
         _main.messageHandler.removeRoomVisitsListener(this);
      }
      
      public function getType() : int
      {
         return 6;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_5971;
      }
      
      public function getFrame() : _SafeCls_2110
      {
         return _frame;
      }
      
      private function populate() : void
      {
         var _loc2_:* = null;
         var _loc1_:Boolean = true;
         for each(_loc2_ in _rooms)
         {
            populateRoomRow(_loc2_,_loc1_);
            _loc1_ = !_loc1_;
         }
      }
      
      private function populateRoomRow(param1:_SafeCls_4221, param2:Boolean) : void
      {
         var _loc4_:_SafeCls_1828 = getRoomRowWindow();
         var _loc3_:uint = param2 ? 4288861930 : 4294967295;
         _loc4_.color = _loc3_;
         var _loc7_:_SafeCls_1728 = _loc4_.findChildByName("room_name_txt");
         _loc7_.caption = param1.roomName;
         new OpenRoomTool(_frame,_main,_loc7_,param1.roomId);
         _loc7_.color = _loc3_;
         var _loc5_:ITextWindow = ITextWindow(_loc4_.findChildByName("time_txt"));
         _loc5_.text = getFormattedTime(param1.enterHour,param1.enterMinute);
         var _loc6_:ITextWindow = ITextWindow(_loc4_.findChildByName("view_room_txt"));
         new OpenRoomInSpectatorMode(_main,_loc6_,param1.roomId);
         _loc6_.color = _loc3_;
         addRoomRowToList(_loc4_,_SafeStr_4652);
      }
      
      private function addRoomRowToList(param1:_SafeCls_1828, param2:IItemListWindow) : void
      {
         param2.addListItem(param1);
         _SafeStr_7324.push(param1);
      }
      
      private function getRoomRowWindow() : _SafeCls_1828
      {
         if(ROOM_ROW_POOL.length > 0)
         {
            return ROOM_ROW_POOL.pop() as _SafeCls_1828;
         }
         return _SafeCls_1828(_SafeStr_6091.clone());
      }
      
      private function storeRoomRowWindow(param1:_SafeCls_1828) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc2_:_SafeCls_1728 = null;
         if(ROOM_ROW_POOL.length < ROOM_ROW_POOL_MAX_SIZE)
         {
            _loc3_ = param1.findChildByName("room_name_txt");
            _loc3_.procedure = null;
            _loc2_ = param1.findChildByName("view_room_txt");
            _loc2_.procedure = null;
            param1.width = _SafeStr_6091.width;
            param1.height = _SafeStr_6091.height;
            ROOM_ROW_POOL.push(param1);
         }
         else
         {
            param1.dispose();
         }
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function onWindow(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_RESIZED" || param2 != _frame)
         {
            return;
         }
         if(!this._SafeStr_5526.running)
         {
            this._SafeStr_5526.reset();
            this._SafeStr_5526.start();
         }
      }
      
      private function onResizeTimer(param1:TimerEvent) : void
      {
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_4652.parent);
         var _loc5_:_SafeCls_1728 = _loc3_.getChildByName("scroller") as _SafeCls_1728;
         var _loc4_:Boolean = _SafeStr_4652.scrollableRegion.height > _SafeStr_4652.height;
         if(_loc5_.visible)
         {
            if(!_loc4_)
            {
               _loc5_.visible = false;
               _SafeStr_4652.width += 17;
            }
         }
         else if(_loc4_)
         {
            _loc5_.visible = true;
            _SafeStr_4652.width -= 17;
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:* = null;
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_4652 != null)
         {
            _SafeStr_4652.removeListItems();
            _SafeStr_4652.dispose();
            _SafeStr_4652 = null;
         }
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         _main = null;
         if(_SafeStr_5526 != null)
         {
            _SafeStr_5526.stop();
            _SafeStr_5526.removeEventListener("timer",onResizeTimer);
            _SafeStr_5526 = null;
         }
         for each(_loc1_ in _SafeStr_7324)
         {
            storeRoomRowWindow(_loc1_);
         }
         if(_SafeStr_6091 != null)
         {
            _SafeStr_6091.dispose();
            _SafeStr_6091 = null;
         }
         _SafeStr_7324 = [];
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
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2383 = "_-Be"
 * @identifier _SafeCls_4105 = "_-N11"
 * @identifier _SafeCls_4221 = "_-in"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_5526 = "_-P2N"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6091 = "_-O1J"
 * @identifier _SafeStr_7324 = "_-e14"
 */
