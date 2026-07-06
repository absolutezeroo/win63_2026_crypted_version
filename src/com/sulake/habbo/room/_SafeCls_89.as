package com.sulake.habbo.room
{
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.habbo.room.utils._SafeCls_1751;
   import com.sulake.habbo.room.utils._SafeCls_1855;
   import com.sulake.habbo.room.utils._SafeCls_2224;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.IRoomInstance;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.RoomGeometry;
   
   [SecureSWF(rename="true")]
   public interface _SafeCls_89 extends _SafeCls_86
   {
      
      function initializeRoom(param1:int, param2:XML, param3:IVector3d = null, param4:Vector.<IAreaHideInfo> = null) : void;
      
      function getRoom(param1:int) : IRoomInstance;
      
      function disposeRoom(param1:int) : void;
      
      function setOwnUserId(param1:int, param2:int) : void;
      
      function setWorldType(param1:int, param2:String) : void;
      
      function getObjectRoom(param1:int) : IRoomObjectController;
      
      function setFurniStackingHeightMap(param1:int, param2:_SafeCls_1751) : void;
      
      function getFurniStackingHeightMap(param1:int) : _SafeCls_1751;
      
      function getLegacyGeometry(param1:int) : _SafeCls_1855;
      
      function getRoomGeometry(param1:int) : RoomGeometry;
      
      function getTileObjectMap(param1:int) : _SafeCls_2224;
      
      function getRoomNumberValue(param1:int, param2:String) : Number;
      
      function getRoomStringValue(param1:int, param2:String) : String;
      
      function setIsPlayingGame(param1:int, param2:Boolean) : void;
      
      function leaveSpectate() : void;
      
      function refreshTileObjectMap(param1:int, param2:String) : void;
      
      function get configuration() : _SafeCls_49;
      
      function get roomSessionManager() : IRoomSessionManager;
      
      function get sessionDataManager() : ISessionDataManager;
      
      function get windowManager() : _SafeCls_63;
      
      function setHanditemControlBlocked(param1:int, param2:Boolean) : void;
      
      function setChooserDisabled(param1:int, param2:Boolean) : void;
      
      function setFreeFurniMovementsMode(param1:int, param2:Boolean) : void;
      
      function setInvisibleFurni(param1:int, param2:Boolean) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_86 = "_-R11"
 * @identifier _SafeCls_89 = "_-vV"
 * @identifier _SafeCls_1751 = "_-921"
 * @identifier _SafeCls_1855 = "_-IH"
 * @identifier _SafeCls_2224 = "_-S2u"
 */
