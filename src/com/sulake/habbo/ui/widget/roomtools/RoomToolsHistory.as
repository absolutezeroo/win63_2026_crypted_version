package com.sulake.habbo.ui.widget.roomtools
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.ui.handler.RoomToolsWidgetHandler;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class RoomToolsHistory
   {
      
      private static const PADDING:int = 5;
      
      private static const SPACING:int = 2;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4574:RoomToolsWidgetHandler;
      
      private var _items:Vector.<_SafeCls_1828> = new Vector.<_SafeCls_1828>();
      
      public function RoomToolsHistory(param1:_SafeCls_63, param2:_SafeCls_76, param3:RoomToolsWidgetHandler)
      {
         super();
         _SafeStr_4574 = param3;
         _assets = param2;
         _windowManager = param1;
         _window = param1.buildFromXML(param2.getAssetByName("room_tools_history_xml").content as XML) as _SafeCls_1828;
      }
      
      public function populate(param1:Vector.<RoomVisitHistoryEntry>) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc2_:_SafeCls_1828 = null;
         clearItems();
         for each(var _loc4_ in param1)
         {
            _loc2_ = _windowManager.buildFromXML(_assets.getAssetByName("room_tools_history_item_xml").content as XML) as _SafeCls_1828;
            _window.addChild(_loc2_);
            _loc2_.findChildByName("room_name").caption = _loc4_.roomName;
            if(_loc3_)
            {
               _loc2_.y = _loc3_.bottom + 2;
            }
            else
            {
               _loc2_.y = 5;
            }
            _loc2_.x = 5;
            _loc2_.id = _loc4_.flatId;
            _loc2_.procedure = onClick;
            _loc3_ = _loc2_;
            _items.push(_loc2_);
         }
         _window.height = _loc3_ ? _loc3_.bottom + 2 * 5 : 2 * 5;
      }
      
      public function dispose() : void
      {
         clearItems();
         _items = null;
         _windowManager = null;
         _SafeStr_4574 = null;
         _assets = null;
         _window.dispose();
         _window = null;
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4574.goToPrivateRoom(param2.id);
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function clearItems() : void
      {
         if(_items == null)
         {
            return;
         }
         for each(var _loc1_ in _items)
         {
            _loc1_.procedure = null;
            _loc1_.dispose();
         }
         _items.length = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4574 = "_-I1v"
 */
