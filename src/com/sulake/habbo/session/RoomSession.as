package com.sulake.habbo.session
{
   import _SafePkg_2937._SafeCls_3219;
   import _SafePkg_3150._SafeCls_3149;
   import _SafePkg_3150._SafeCls_3991;
   import _SafePkg_2424._SafeCls_2877;
   import _SafePkg_2424._SafeCls_3276;
   import _SafePkg_2424._SafeCls_3402;
   import _SafePkg_2424._SafeCls_2967;
   import _SafePkg_2424._SafeCls_3626;
   import _SafePkg_2459._SafeCls_3944;
   import _SafePkg_2459._SafeCls_3172;
   import _SafePkg_2459._SafeCls_2458;
   import _SafePkg_1710._SafeCls_2961;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1727._SafeCls_2971;
   import _SafePkg_2240._SafeCls_3048;
   import _SafePkg_2240._SafeCls_3464;
   import _SafePkg_2240._SafeCls_3988;
   import _SafePkg_2240._SafeCls_2720;
   import _SafePkg_2240._SafeCls_2239;
   import _SafePkg_2609._SafeCls_3222;
   import _SafePkg_2609._SafeCls_2876;
   import _SafePkg_2609._SafeCls_3249;
   import _SafePkg_2609._SafeCls_3411;
   import _SafePkg_2609._SafeCls_3867;
   import _SafePkg_2609._SafeCls_3960;
   import _SafePkg_3158.Game2GameChatMessageComposer;
   import _SafePkg_2136._SafeCls_2559;
   import _SafePkg_2136._SafeCls_3238;
   import _SafePkg_2136._SafeCls_2851;
   import _SafePkg_2136._SafeCls_3539;
   import _SafePkg_2136._SafeCls_3384;
   import _SafePkg_2136._SafeCls_3089;
   import _SafePkg_2136._SafeCls_3952;
   import _SafePkg_2136._SafeCls_2914;
   import _SafePkg_2136._SafeCls_3556;
   import _SafePkg_2136._SafeCls_3921;
   import _SafePkg_1960._SafeCls_2631;
   import _SafePkg_1960._SafeCls_3311;
   import _SafePkg_1960._SafeCls_1959;
   import _SafePkg_1910._SafeCls_2749;
   import _SafePkg_2557._SafeCls_3559;
   import _SafePkg_2557._SafeCls_3227;
   import _SafePkg_2557._SafeCls_3315;
   import _SafePkg_2557._SafeCls_3546;
   import _SafePkg_2557._SafeCls_3965;
   import _SafePkg_2557._SafeCls_3872;
   import _SafePkg_2557._SafeCls_2722;
   import _SafePkg_2557._SafeCls_2556;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.tracking._SafeCls_72;
   import flash.utils.getTimer;
   
   public class RoomSession implements IRoomSession
   {
      
      private const CHAT_LAG_WARNING_LIMIT:int = 2500;
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_6722:int = 0;
      
      private var _SafeStr_7762:String = "";
      
      private var _SafeStr_9294:Boolean = false;
      
      private var _roomResources:String = "";
      
      private var _SafeStr_5516:IMessageComposer = null;
      
      private var _SafeStr_4597:String = "RSE_CREATED";
      
      private var _SafeStr_5962:UserDataManager;
      
      private var _SafeStr_9146:int = -1;
      
      private var _SafeStr_7421:Boolean = false;
      
      private var _SafeStr_6868:int = 0;
      
      private var _playTestMode:Boolean = false;
      
      private var _tradeMode:int = 0;
      
      private var _isGuildRoom:Boolean = false;
      
      private var _isSpectatorMode:Boolean = false;
      
      private var _SafeStr_8870:Boolean = false;
      
      private var _doorMode:int;
      
      private var _SafeStr_6272:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_7920:int = 0;
      
      private var _habboTracking:_SafeCls_72 = null;
      
      private var _SafeStr_8805:Boolean = false;
      
      private var _SafeStr_8539:Boolean = false;
      
      private var _SafeStr_9638:Boolean = false;
      
      private var _SafeStr_7435:_SafeCls_2961 = null;
      
      public function RoomSession()
      {
         super();
         _SafeStr_5962 = new UserDataManager();
      }
      
      public function set connection(param1:IConnection) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_4568 = param1;
         if(_SafeStr_5962 != null)
         {
            _SafeStr_5962.connection = param1;
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_4568 = null;
         if(_SafeStr_5962 != null)
         {
            _SafeStr_5962.dispose();
            _SafeStr_5962 = null;
         }
         if(_SafeStr_6272 != null)
         {
            _SafeStr_6272.dispose();
            _SafeStr_6272 = null;
         }
         if(_SafeStr_5516)
         {
            _SafeStr_5516.dispose();
            _SafeStr_5516 = null;
         }
         if(_SafeStr_7435 != null)
         {
            _SafeStr_7435 = null;
         }
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function set roomId(param1:int) : void
      {
         _SafeStr_6722 = param1;
      }
      
      public function get roomPassword() : String
      {
         return _SafeStr_7762;
      }
      
      public function set roomPassword(param1:String) : void
      {
         _SafeStr_7762 = param1;
      }
      
      public function get roomResources() : String
      {
         return _roomResources;
      }
      
      public function set roomResources(param1:String) : void
      {
         _roomResources = param1;
      }
      
      public function get openConnectionComposer() : IMessageComposer
      {
         return _SafeStr_5516;
      }
      
      public function set openConnectionComposer(param1:IMessageComposer) : void
      {
         _SafeStr_5516 = param1;
      }
      
      public function get state() : String
      {
         return _SafeStr_4597;
      }
      
      public function get habboTracking() : _SafeCls_72
      {
         return _habboTracking;
      }
      
      public function set habboTracking(param1:_SafeCls_72) : void
      {
         _habboTracking = param1;
      }
      
      public function get isGameSession() : Boolean
      {
         return _SafeStr_8539;
      }
      
      public function set isGameSession(param1:Boolean) : void
      {
         _SafeStr_8539 = param1;
      }
      
      public function get roomModerationSettings() : _SafeCls_2961
      {
         return _SafeStr_7435;
      }
      
      public function set roomModerationSettings(param1:_SafeCls_2961) : void
      {
         _SafeStr_7435 = param1;
      }
      
      public function get playTestMode() : Boolean
      {
         return _playTestMode;
      }
      
      public function set playTestMode(param1:Boolean) : void
      {
         _playTestMode = param1;
      }
      
      public function trackEventLogOncePerSession(param1:String, param2:String, param3:String) : void
      {
         _habboTracking.trackEventLogOncePerSession(param1,param2,param3);
      }
      
      public function start() : Boolean
      {
         if(_SafeStr_4597 == "RSE_CREATED" && _SafeStr_4568 != null)
         {
            _SafeStr_4597 = "RSE_STARTED";
            if(!_SafeStr_9294)
            {
               if(_SafeStr_5516)
               {
                  return sendPredefinedOpenConnection();
               }
               return sendOpenFlatConnectionMessage();
            }
            return true;
         }
         return false;
      }
      
      public function reset(param1:int) : void
      {
         if(param1 != _SafeStr_6722)
         {
            _SafeStr_6722 = param1;
            _SafeStr_7421 = false;
            _SafeStr_6868 = 0;
            _tradeMode = 0;
            _isSpectatorMode = false;
         }
      }
      
      private function sendOpenFlatConnectionMessage() : Boolean
      {
         if(_SafeStr_4568 == null)
         {
            return false;
         }
         _SafeStr_4568.send(new _SafeCls_1959(_SafeStr_6722,_SafeStr_7762));
         return true;
      }
      
      private function sendPredefinedOpenConnection() : Boolean
      {
         if(_SafeStr_4568 == null)
         {
            return false;
         }
         _SafeStr_4568.send(_SafeStr_5516);
         _SafeStr_5516 = null;
         return true;
      }
      
      public function sendChatMessage(param1:String, param2:int = 0) : void
      {
         if(_SafeStr_4568 == null)
         {
            return;
         }
         if(_SafeStr_8539)
         {
            _SafeStr_4568.send(new Game2GameChatMessageComposer(param1));
         }
         else
         {
            param1 = param1.replace(/&#[0-9]+;/g,"");
            _SafeStr_4568.send(new _SafeCls_2239(param1,param2,_SafeStr_7920));
            _SafeStr_6272.add(_SafeStr_7920,getTimer());
            _SafeStr_7920 = _SafeStr_7920 + 1;
         }
      }
      
      public function sendChangeMottoMessage(param1:String) : void
      {
         _SafeStr_4568.send(new _SafeCls_3626(param1));
      }
      
      public function receivedChatWithTrackingId(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = _SafeStr_6272.remove(param1);
         if(_loc2_ != null)
         {
            _loc3_ = getTimer();
            if(_loc3_ - int(_loc2_) > 2500)
            {
               if(_habboTracking != null)
               {
                  _habboTracking.chatLagDetected(_loc3_);
               }
            }
         }
      }
      
      public function sendShoutMessage(param1:String, param2:int = 0) : void
      {
         if(_SafeStr_4568 == null)
         {
            return;
         }
         _SafeStr_4568.send(new _SafeCls_3048(param1,param2));
      }
      
      public function sendWhisperMessage(param1:String, param2:String, param3:int = 0) : void
      {
         if(_SafeStr_4568 == null)
         {
            return;
         }
         _SafeStr_4568.send(new _SafeCls_3464(param1,param2,param3));
      }
      
      public function sendChatTypingMessage(param1:Boolean) : void
      {
         if(_SafeStr_4568 == null)
         {
            return;
         }
         if(param1)
         {
            _SafeStr_4568.send(new _SafeCls_2720());
         }
         else
         {
            _SafeStr_4568.send(new _SafeCls_3988());
         }
      }
      
      public function sendAvatarExpressionMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_2967(param1));
      }
      
      public function sendSignMessage(param1:int) : void
      {
         if(param1 >= 0 && param1 <= 17)
         {
            _SafeStr_4568.send(new _SafeCls_2877(param1));
         }
      }
      
      public function sendDanceMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3276(param1));
      }
      
      public function sendChangePostureMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3402(param1));
      }
      
      public function sendCreditFurniRedeemMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_2876(param1));
      }
      
      public function sendPresentOpenMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3867(param1));
      }
      
      public function sendOpenPetPackageMessage(param1:int, param2:String) : void
      {
         _SafeStr_4568.send(new _SafeCls_3249(param1,param2));
      }
      
      public function sendRoomDimmerGetPresetsMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3222(param1));
      }
      
      public function sendRoomDimmerSavePresetMessage(param1:int, param2:int, param3:uint, param4:int, param5:Boolean, param6:int) : void
      {
         var _loc7_:String = "000000" + param3.toString(16).toUpperCase();
         var _loc8_:String = "#" + _loc7_.substr(_loc7_.length - 6);
         _SafeStr_4568.send(new _SafeCls_3411(param1,param2,_loc8_,param4,param5,param6));
      }
      
      public function sendRoomDimmerChangeStateMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3960(param1));
      }
      
      public function sendConversionPoint(param1:String, param2:String, param3:String, param4:String = null, param5:int = 0) : void
      {
         _SafeStr_4568.send(new _SafeCls_2175(param1,param2,param3,param4,param5));
      }
      
      public function sendPollStartMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3944(param1));
      }
      
      public function sendPollRejectMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_2458(param1));
      }
      
      public function sendPollAnswerMessage(param1:int, param2:int, param3:Array) : void
      {
         _SafeStr_4568.send(new _SafeCls_3172(param1,param2,param3));
      }
      
      public function sendPeerUsersClassificationMessage(param1:String) : void
      {
         _SafeStr_4568.send(new _SafeCls_3991(param1));
      }
      
      public function sendRoomUsersClassificationMessage(param1:String) : void
      {
         _SafeStr_4568.send(new _SafeCls_3149(param1));
      }
      
      public function sendVisitFlatMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_1959(param1));
      }
      
      public function sendVisitUserMessage(param1:String) : void
      {
         _SafeStr_4568.send(new _SafeCls_2971(param1));
      }
      
      public function ambassadorAlert(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_2722(param1));
      }
      
      public function kickUser(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3227(param1));
      }
      
      public function banUserWithDuration(param1:int, param2:String) : void
      {
         _SafeStr_4568.send(new _SafeCls_2556(param1,param2,roomId));
      }
      
      public function muteUser(param1:int, param2:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3559(param1,param2,roomId));
      }
      
      public function unmuteUser(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3546(param1,roomId));
      }
      
      public function assignRights(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3965(param1));
      }
      
      public function removeRights(param1:int) : void
      {
         var _loc3_:Array = [];
         _loc3_.push(param1);
         var _loc2_:_SafeCls_3872 = new _SafeCls_3872(_loc3_);
         _SafeStr_4568.send(_loc2_);
      }
      
      public function letUserIn(param1:String, param2:Boolean) : void
      {
         _SafeStr_4568.send(new _SafeCls_3315(param1,param2));
      }
      
      public function pickUpPet(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_2851(param1));
      }
      
      public function mountPet(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3238(param1,true));
      }
      
      public function togglePetRidingPermission(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3089(param1));
      }
      
      public function togglePetBreedingPermission(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3539(param1));
      }
      
      public function dismountPet(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3238(param1,false));
      }
      
      public function removeSaddleFromPet(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3921(param1));
      }
      
      public function harvestPet(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_2914(param1));
      }
      
      public function compostPlant(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3384(param1));
      }
      
      public function requestPetCommands(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_2559(param1));
      }
      
      public function useProductForPet(param1:int, param2:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_2749(param1,param2));
      }
      
      public function plantSeed(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3952(param1));
      }
      
      public function sendScriptProceed() : void
      {
         _SafeStr_4568.send(new _SafeCls_3219());
      }
      
      public function quit() : void
      {
         if(_SafeStr_4568 != null)
         {
            _SafeStr_4568.send(new _SafeCls_2631());
         }
      }
      
      public function changeQueue(param1:int) : void
      {
         if(_SafeStr_4568 == null)
         {
            return;
         }
         _SafeStr_4568.send(new _SafeCls_3311(param1));
      }
      
      public function sendUpdateClothingChangeFurniture(param1:int, param2:String, param3:String) : void
      {
         if(_SafeStr_4568 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_3556 = new _SafeCls_3556(param1,param2,param3);
         _SafeStr_4568.send(_loc4_);
         _loc4_.dispose();
         _loc4_ = null;
      }
      
      public function get userDataManager() : _SafeCls_2765
      {
         return _SafeStr_5962 as _SafeCls_2765;
      }
      
      public function get ownUserRoomId() : int
      {
         return _SafeStr_9146;
      }
      
      public function set ownUserRoomId(param1:int) : void
      {
         _SafeStr_9146 = param1;
      }
      
      public function set isRoomOwner(param1:Boolean) : void
      {
         _SafeStr_7421 = param1;
      }
      
      public function get isRoomOwner() : Boolean
      {
         return _SafeStr_7421;
      }
      
      public function set roomControllerLevel(param1:int) : void
      {
         if(param1 >= 0 && param1 <= 5)
         {
            _SafeStr_6868 = param1;
         }
         else
         {
            _SafeCls_51.log("Invalid roomControllerLevel " + param1 + ", setting to ROOM_CONTROL_LEVEL_NONE instead");
            _SafeStr_6868 = 0;
         }
      }
      
      public function get roomControllerLevel() : int
      {
         if(_playTestMode)
         {
            return 0;
         }
         return _SafeStr_6868;
      }
      
      public function get tradeMode() : int
      {
         return _tradeMode;
      }
      
      public function get isPrivateRoom() : Boolean
      {
         return true;
      }
      
      public function set tradeMode(param1:int) : void
      {
         _tradeMode = param1;
      }
      
      public function get isGuildRoom() : Boolean
      {
         return _isGuildRoom;
      }
      
      public function set isGuildRoom(param1:Boolean) : void
      {
         _isGuildRoom = param1;
      }
      
      public function get isNoobRoom() : Boolean
      {
         return _doorMode == 4;
      }
      
      public function set doorMode(param1:int) : void
      {
         _doorMode = param1;
      }
      
      public function get doorMode() : int
      {
         return _doorMode;
      }
      
      public function get isSpectatorMode() : Boolean
      {
         return _isSpectatorMode;
      }
      
      public function set isSpectatorMode(param1:Boolean) : void
      {
         _isSpectatorMode = param1;
      }
      
      public function get arePetsAllowed() : Boolean
      {
         return _SafeStr_8870;
      }
      
      public function set arePetsAllowed(param1:Boolean) : void
      {
         _SafeStr_8870 = param1;
      }
      
      public function get areBotsAllowed() : Boolean
      {
         return _SafeStr_7421;
      }
      
      public function get isUserDecorating() : Boolean
      {
         return _SafeStr_8805;
      }
      
      public function set isUserDecorating(param1:Boolean) : void
      {
         _SafeStr_8805 = param1;
      }
      
      public function get isNuxNotComplete() : Boolean
      {
         return _SafeStr_9638;
      }
      
      public function set isNuxNotComplete(param1:Boolean) : void
      {
         _SafeStr_9638 = param1;
      }
      
      public function set skipOpc(param1:Boolean) : void
      {
         _SafeStr_9294 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1959 = "_-a2D"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2239 = "_-vz"
 * @identifier _SafeCls_2458 = "_-h1x"
 * @identifier _SafeCls_2556 = "_-q11"
 * @identifier _SafeCls_2559 = "_-F1"
 * @identifier _SafeCls_2631 = "_-11Y"
 * @identifier _SafeCls_2720 = "_-vd"
 * @identifier _SafeCls_2722 = "_-m1L"
 * @identifier _SafeCls_2749 = "_-V1M"
 * @identifier _SafeCls_2765 = "_-M1h"
 * @identifier _SafeCls_2851 = "_-R1T"
 * @identifier _SafeCls_2876 = "_-E1"
 * @identifier _SafeCls_2877 = "_-21D"
 * @identifier _SafeCls_2914 = "_-kf"
 * @identifier _SafeCls_2961 = "_-X1F"
 * @identifier _SafeCls_2967 = "_-Pf"
 * @identifier _SafeCls_2971 = "_-3T"
 * @identifier _SafeCls_3048 = "_-Q2P"
 * @identifier _SafeCls_3089 = "_-W1Z"
 * @identifier _SafeCls_3149 = "_-N2f"
 * @identifier _SafeCls_3172 = "_-K2E"
 * @identifier _SafeCls_3219 = "_-J1W"
 * @identifier _SafeCls_3222 = "_-7i"
 * @identifier _SafeCls_3227 = "_-L10"
 * @identifier _SafeCls_3238 = "_-MD"
 * @identifier _SafeCls_3249 = "_-Gg"
 * @identifier _SafeCls_3276 = "_-F1z"
 * @identifier _SafeCls_3311 = "_-G7"
 * @identifier _SafeCls_3315 = "_-QX"
 * @identifier _SafeCls_3384 = "_-U2i"
 * @identifier _SafeCls_3402 = "_-M28"
 * @identifier _SafeCls_3411 = "_-bx"
 * @identifier _SafeCls_3464 = "_-e17"
 * @identifier _SafeCls_3539 = "_-S1n"
 * @identifier _SafeCls_3546 = "_-Zv"
 * @identifier _SafeCls_3556 = "_-v1b"
 * @identifier _SafeCls_3559 = "_-82P"
 * @identifier _SafeCls_3626 = "_-Z6"
 * @identifier _SafeCls_3867 = "_-d19"
 * @identifier _SafeCls_3872 = "_-l1"
 * @identifier _SafeCls_3921 = "_-z1q"
 * @identifier _SafeCls_3944 = "_-11"
 * @identifier _SafeCls_3952 = "_-X2s"
 * @identifier _SafeCls_3960 = "_-g12"
 * @identifier _SafeCls_3965 = "_-jX"
 * @identifier _SafeCls_3988 = "_-j1"
 * @identifier _SafeCls_3991 = "_-NZ"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafePkg_1910 = "_-s1N"
 * @identifier _SafePkg_1960 = "_-ik"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafePkg_2240 = "_-Q29"
 * @identifier _SafePkg_2424 = "_-JN"
 * @identifier _SafePkg_2459 = "_-Lc"
 * @identifier _SafePkg_2557 = "_-zx"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafePkg_2937 = "_-016"
 * @identifier _SafePkg_3150 = "_-H2C"
 * @identifier _SafePkg_3158 = "_-T1U"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_5516 = "_-K2C"
 * @identifier _SafeStr_5962 = "_-31i"
 * @identifier _SafeStr_6272 = "_-U13"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_6868 = "_-914"
 * @identifier _SafeStr_7421 = "_-72I"
 * @identifier _SafeStr_7435 = "_-92X"
 * @identifier _SafeStr_7762 = "_-J1P"
 * @identifier _SafeStr_7920 = "_-L0"
 * @identifier _SafeStr_8539 = "_-my"
 * @identifier _SafeStr_8805 = "_-x1N"
 * @identifier _SafeStr_8870 = "_-j1B"
 * @identifier _SafeStr_9146 = "_-61p"
 * @identifier _SafeStr_9294 = "_-rC"
 * @identifier _SafeStr_9638 = "_-V2Q"
 */
