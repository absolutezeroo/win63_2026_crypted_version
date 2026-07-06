package com.sulake.habbo.room
{
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.game._SafeCls_60;
   import com.sulake.habbo.room.utils._SafeCls_1751;
   import com.sulake.habbo.room.utils._SafeCls_1855;
   import com.sulake.habbo.room.utils._SafeCls_2224;
   import com.sulake.habbo.room.utils._SafeCls_1738;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.IRoomInstance;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.renderer.IRoomRenderingCanvas;
   import flash.events.IEventDispatcher;
   
   [SecureSWF(rename="true")]
   public interface _SafeCls_87 extends _SafeCls_86
   {
      
      function getRoom(param1:int) : IRoomInstance;
      
      function getRoomObjectCategory(param1:String) : int;
      
      function getRoomObject(param1:int, param2:int, param3:int) : IRoomObject;
      
      function getRoomObjectWithIndex(param1:int, param2:int, param3:int) : IRoomObject;
      
      function getRoomObjectCount(param1:int, param2:int) : int;
      
      function updateObjectRoomWindow(param1:int, param2:int, param3:Boolean = true) : void;
      
      function setObjectMoverIconSprite(param1:int, param2:int, param3:Boolean, param4:String = null, param5:IStuffData = null, param6:int = -1, param7:int = -1, param8:String = null) : void;
      
      function setObjectMoverIconSpriteVisible(param1:Boolean) : void;
      
      function removeObjectMoverIconSprite() : void;
      
      function getSelectedObjectData(param1:int) : ISelectedRoomObjectData;
      
      function setSelectedObjectData(param1:int, param2:_SafeCls_1738) : void;
      
      function setPlacedObjectData(param1:int, param2:_SafeCls_1738) : void;
      
      function getPlacedObjectData(param1:int) : ISelectedRoomObjectData;
      
      function get connection() : IConnection;
      
      function get events() : IEventDispatcher;
      
      function get gameEngine() : _SafeCls_60;
      
      function getLegacyGeometry(param1:int) : _SafeCls_1855;
      
      function getFurniStackingHeightMap(param1:int) : _SafeCls_1751;
      
      function getTileObjectMap(param1:int) : _SafeCls_2224;
      
      function getSelectionArrow(param1:int) : IRoomObjectController;
      
      function getTileCursor(param1:int) : IRoomObjectController;
      
      function getIsPlayingGame(param1:int) : Boolean;
      
      function getActiveRoomIsPlayingGame() : Boolean;
      
      function get activeRoomHasHanditemControlBlocked() : Boolean;
      
      function get activeRoomHasChooserDisabled() : Boolean;
      
      function get activeRoomHasFreeFurniMovementsMode() : Boolean;
      
      function requestRoomAdImage(param1:int, param2:int, param3:int, param4:String, param5:String) : void;
      
      function requestMouseCursor(param1:String, param2:int, param3:String) : void;
      
      function addFloorHole(param1:int, param2:int) : void;
      
      function removeFloorHole(param1:int, param2:int) : void;
      
      function getActiveRoomActiveCanvas() : IRoomRenderingCanvas;
      
      function requestBadgeImageAsset(param1:int, param2:int, param3:int, param4:String, param5:Boolean = true) : void;
      
      function requestFurniIconAsset(param1:int, param2:int, param3:int, param4:Boolean, param5:int, param6:String) : void;
      
      function get isDecorateMode() : Boolean;
      
      function get isGameMode() : Boolean;
      
      function get playerUnderCursor() : int;
      
      function get configuration() : _SafeCls_49;
      
      function get roomSessionManager() : IRoomSessionManager;
      
      function get sessionDataManager() : ISessionDataManager;
      
      function get toolbar() : IHabboToolbar;
      
      function get catalog() : IHabboCatalog;
      
      function get roomEvents() : IHabboUserDefinedRoomEvents;
      
      function get windowManager() : _SafeCls_63;
      
      function isAreaSelectionMode() : Boolean;
      
      function get areaSelectionManager() : IRoomAreaSelectionManager;
      
      function isMoveBlocked() : Boolean;
      
      function isWhereYouClickWhereYouGo() : Boolean;
      
      function setClickSettings(param1:String, param2:Boolean, param3:Boolean) : void;
      
      function get clickThroughUsers() : Boolean;
      
      function get clickThroughFurni() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_60 = "_-io"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_86 = "_-R11"
 * @identifier _SafeCls_87 = "_-K1G"
 * @identifier _SafeCls_1738 = "_-U2D"
 * @identifier _SafeCls_1751 = "_-921"
 * @identifier _SafeCls_1855 = "_-IH"
 * @identifier _SafeCls_2224 = "_-S2u"
 */
