package com.sulake.habbo.communication.demo
{
   import _SafePkg_3838._SafeCls_3837;
   import _SafePkg_1820._SafeCls_2893;
   import _SafePkg_2018._SafeCls_3669;
   import _SafePkg_2018._SafeCls_2947;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_2152._SafeCls_2990;
   import _SafePkg_2152._SafeCls_3162;
   import _SafePkg_2136._SafeCls_2548;
   import _SafePkg_3941._SafeCls_3940;
   import _SafePkg_1712._SafeCls_3993;
   import _SafePkg_1712._SafeCls_3567;
   import _SafePkg_1712._SafeCls_3229;
   import _SafePkg_1712._SafeCls_3612;
   import _SafePkg_1712._SafeCls_3373;
   import _SafePkg_1708._SafeCls_3650;
   import _SafePkg_1708._SafeCls_3720;
   import _SafePkg_1708._SafeCls_3935;
   import _SafePkg_1708._SafeCls_3945;
   import _SafePkg_1708._SafeCls_1707;
   import _SafePkg_1708._SafeCls_3694;
   import _SafePkg_1708._SafeCls_2509;
   import _SafePkg_1708._SafeCls_2026;
   import com.hurlant.crypto.rsa.RSAKey;
   import com.hurlant.math.BigInteger;
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.encryption.CryptoTools;
   import com.sulake.core.communication.encryption.IEncryption;
   import com.sulake.core.communication.handshake._SafeCls_2089;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.login.AvatarData;
   import com.sulake.habbo.utils.CommunicationUtils;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1951
   {
      
      private var _SafeStr_4617:_SafeCls_98;
      
      private var _communication:_SafeCls_73;
      
      private var _SafeStr_5854:_SafeCls_2089;
      
      private var _privateKey:String;
      
      private var _handshakeInProgress:Boolean;
      
      private var _logoutInProgress:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent> = new Vector.<IMessageEvent>(0);
      
      private var _rsa:RSAKey;
      
      public function _SafeCls_1951(param1:_SafeCls_98, param2:_SafeCls_73)
      {
         super();
         _SafeStr_4617 = param1;
         _communication = param2;
         var _loc3_:IConnection = _communication.connection;
         if(_loc3_ == null)
         {
            throw new Error("Connection is required to initialize!");
         }
         _loc3_.addEventListener("connect",onConnectionEstablished);
         _loc3_.addEventListener("close",onConnectionDisconnected);
         addHabboConnectionMessageEvent(new _SafeCls_1707(onDisconnectReason));
         addHabboConnectionMessageEvent(new _SafeCls_2509(onCompleteDiffieHandshake));
         addHabboConnectionMessageEvent(new _SafeCls_3935(onPing));
         addHabboConnectionMessageEvent(new _SafeCls_3694(onUniqueMachineId));
         addHabboConnectionMessageEvent(new _SafeCls_2947(onLoginFailedHotelClosed));
         addHabboConnectionMessageEvent(new _SafeCls_3945(onGenericError));
         addHabboConnectionMessageEvent(new _SafeCls_3650(onInitDiffieHandshake));
         addHabboConnectionMessageEvent(new _SafeCls_3720(onIdentityAccounts));
         addHabboConnectionMessageEvent(new _SafeCls_3837(onErrorReport));
         addHabboConnectionMessageEvent(new _SafeCls_3669(onMaintenance));
         addHabboConnectionMessageEvent(new _SafeCls_2026(onAuthenticationOK));
         _SafeStr_4617.context.events.addEventListener("unload",unloading);
      }
      
      private static function setReasonProperty(param1:String, param2:String) : String
      {
         if(param1.indexOf("%reason%") != -1)
         {
            return param1.replace("%reason%",param2);
         }
         return param1;
      }
      
      public function dispose() : void
      {
         var _loc1_:IConnection = null;
         if(_communication)
         {
            _loc1_ = _communication.connection;
            if(_loc1_ != null)
            {
               _loc1_.removeEventListener("connect",onConnectionEstablished);
               _loc1_.removeEventListener("close",onConnectionDisconnected);
            }
            for each(var _loc2_ in _messageEvents)
            {
               _communication.removeHabboConnectionMessageEvent(_loc2_);
            }
            _messageEvents = new Vector.<IMessageEvent>(0);
         }
         _SafeStr_4617 = null;
         _communication = null;
         _SafeStr_5854 = null;
      }
      
      private function addHabboConnectionMessageEvent(param1:IMessageEvent) : void
      {
         _communication.addHabboConnectionMessageEvent(param1);
         _messageEvents.push(param1);
      }
      
      private function unloading(param1:Event) : void
      {
         _logoutInProgress = true;
      }
      
      private function onInitDiffieHandshake(param1:IMessageEvent) : void
      {
         var _loc9_:String = null;
         var _loc16_:IConnection = param1.connection;
         var _loc2_:_SafeCls_3650 = param1 as _SafeCls_3650;
         var _loc3_:ByteArray = new ByteArray();
         var _loc4_:ByteArray = new ByteArray();
         _loc3_.writeBytes(CryptoTools.hexStringToByteArray(_loc2_.encryptedPrime));
         _loc4_.writeBytes(CryptoTools.hexStringToByteArray(_loc2_.encryptedGenerator));
         var _loc5_:ByteArray = new ByteArray();
         var _loc8_:ByteArray = new ByteArray();
         _rsa = RSAKey.parsePublicKey(_SafeCls_19._SafeStr_40(-1820302793),"10001");
         _rsa.verify(_loc3_,_loc5_,_loc3_.length);
         _rsa.verify(_loc4_,_loc8_,_loc4_.length);
         var _loc11_:BigInteger = new BigInteger(_loc5_.toString(),10);
         var _loc12_:BigInteger = new BigInteger(_loc8_.toString(),10);
         var _loc10_:BigInteger = BigInteger.nbv(2);
         if(_loc11_.compareTo(_loc10_) <= 0 || _loc12_.compareTo(_loc11_) >= 0)
         {
            _SafeCls_48.crash("Invalid DH prime and generator",29);
            return;
         }
         if(_loc11_.equals(_loc12_))
         {
            _SafeCls_48.crash("Invalid DH prime and generator",29);
            return;
         }
         _SafeStr_5854 = _communication.initializeKeyExchange(_loc11_,_loc12_);
         var _loc6_:String = null;
         var _loc13_:int = 10;
         var _loc7_:String = null;
         while(_loc13_ > 0)
         {
            _loc7_ = generateRandomHexString(30);
            _SafeStr_5854.init(_loc7_);
            _loc9_ = _SafeStr_5854.getPublicKey(10);
            if(_loc9_.length >= 64)
            {
               _loc6_ = _loc9_;
               _privateKey = _loc7_;
               break;
            }
            if(_loc6_ == null || _loc9_.length > _loc6_.length)
            {
               _loc6_ = _loc9_;
               _privateKey = _loc7_;
            }
            _loc13_--;
         }
         if(_loc7_ != _privateKey)
         {
            _SafeStr_5854.init(_privateKey);
         }
         var _loc15_:ByteArray = new ByteArray();
         var _loc14_:ByteArray = new ByteArray();
         _loc15_.writeMultiByte(_loc6_,"iso-8859-1");
         _rsa.encrypt(_loc15_,_loc14_,_loc15_.length);
         _loc16_.sendUnencrypted(new _SafeCls_3373(CryptoTools.byteArrayToHexString(_loc14_)));
      }
      
      private function onCompleteDiffieHandshake(param1:IMessageEvent) : void
      {
         var _loc9_:IEncryption = null;
         var _loc7_:IConnection = param1.connection;
         var _loc4_:_SafeCls_2509 = param1 as _SafeCls_2509;
         var _loc6_:ByteArray = new ByteArray();
         var _loc3_:ByteArray = new ByteArray();
         _loc6_.writeBytes(CryptoTools.hexStringToByteArray(_loc4_.encryptedPublicKey));
         _rsa.verify(_loc6_,_loc3_,_loc6_.length);
         _rsa.dispose();
         _SafeStr_5854.generateSharedKey(_loc3_.toString(),10);
         var _loc2_:String = _SafeStr_5854.getSharedKey(16).toUpperCase();
         if(!_SafeStr_5854.isValidServerPublicKey())
         {
            return;
         }
         var _loc8_:ByteArray = CryptoTools.hexStringToByteArray(_loc2_);
         _loc8_.position = 0;
         var _loc5_:IEncryption = _communication.initializeEncryption();
         _loc5_.init(_loc8_);
         if(_loc4_.serverClientEncryption)
         {
            _loc9_ = _communication.initializeEncryption();
            _loc9_.init(_loc8_);
         }
         _loc7_.setEncryption(_loc5_,_loc9_);
         _handshakeInProgress = false;
         _SafeStr_4617.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_HANDSHAKED");
         _SafeStr_4617.sendConnectionParameters(_loc7_);
      }
      
      private function onAuthenticationOK(param1:_SafeCls_2026) : void
      {
         var _loc4_:IConnection = param1.connection;
         _SafeStr_4617.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_AUTHENTICATED");
         var _loc2_:_SafeCls_3993 = new _SafeCls_3993();
         _loc4_.send(_loc2_);
         var _loc3_:_SafeCls_2175 = new _SafeCls_2175("Login","socket","client.auth_ok");
         _loc4_.send(_loc3_);
         var _loc5_:_SafeCls_2548 = new _SafeCls_2548();
         _loc4_.send(_loc5_);
         _communication.suggestedLoginActions = param1.suggestedLoginActions;
         _SafeStr_4617.loginOk();
      }
      
      private function onLoginFailedHotelClosed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2990 = (param1 as _SafeCls_2947).getParser();
         _SafeStr_4617.handleLoginFailedHotelClosedMessage(_loc2_.openHour,_loc2_.openMinute);
      }
      
      private function onGenericError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2893 = (param1 as _SafeCls_3945).getParser();
         switch(_loc2_.errorCode)
         {
            case -3:
               _SafeStr_4617.alert("${connection.error.id.title}","${connection.login.error.-3.desc}");
               break;
            case -400:
               _SafeStr_4617.alert("${connection.error.id.title}","${connection.login.error.-400.desc}");
         }
      }
      
      private function onPing(param1:IMessageEvent) : void
      {
         var _loc2_:IConnection = param1.connection;
         var _loc3_:_SafeCls_3229 = new _SafeCls_3229();
         _loc2_.send(_loc3_);
      }
      
      [SecureSWF(controlFlow="0",codeWrap="off")]
      private function onUniqueMachineId(param1:_SafeCls_3694) : void
      {
         CommunicationUtils.writeSOLProperty("machineid",param1.machineID);
      }
      
      private function onIdentityAccounts(param1:_SafeCls_3720) : void
      {
         var _loc3_:String = null;
         var _loc6_:AvatarData = null;
         var _loc4_:Vector.<AvatarData> = new Vector.<AvatarData>(0);
         var _loc2_:Dictionary = param1.getParser().accounts;
         for(var _loc5_ in _loc2_)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc6_ = new AvatarData(null);
            _loc6_.id = parseInt(_loc5_);
            _loc6_.name = _loc3_;
            _loc4_.push(_loc6_);
         }
         _SafeStr_4617.onUserList(_loc4_);
      }
      
      private function onErrorReport(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3940 = (param1 as _SafeCls_3837).getParser();
         var _loc3_:int = _loc2_.errorCode;
         var _loc4_:int = _loc2_.messageId;
         _SafeStr_4617.handleErrorMessage(_loc3_,_loc4_);
      }
      
      private function onConnectionEstablished(param1:Event = null) : void
      {
         var _loc2_:IConnection = _communication.connection;
         if(_loc2_ != null)
         {
            _SafeStr_4617.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_ESTABLISHED");
            _logoutInProgress = false;
            _handshakeInProgress = true;
            _SafeStr_4617.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_HANDSHAKING");
            _loc2_.sendUnencrypted(new _SafeCls_3567());
            _loc2_.sendUnencrypted(new _SafeCls_3612());
         }
      }
      
      private function onMaintenance(param1:_SafeCls_3669) : void
      {
         var _loc2_:_SafeCls_3162 = param1.parser as _SafeCls_3162;
         _SafeCls_51.log("Got maintenance status, with minutes left: " + _loc2_.minutesUntilMaintenance.toString());
         _SafeStr_4617.localization.registerParameter("disconnected.maintenance_status","%minutes%",_loc2_.minutesUntilMaintenance.toString());
         var _loc3_:String = _SafeStr_4617.localization.getLocalization("disconnected.maintenance_status");
         _SafeStr_4617.disconnected(-2,_loc3_);
      }
      
      private function onDisconnectReason(param1:_SafeCls_1707) : void
      {
         if(_handshakeInProgress)
         {
            _SafeStr_4617.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_HANDSHAKE_FAIL");
         }
         _SafeCls_51.log("[HabboLogin] Got disconnect reason: " + param1.reason);
         _SafeStr_4617.disconnected(param1.reason,param1.getReasonName());
         _handshakeInProgress = false;
         _logoutInProgress = true;
      }
      
      private function handleWebLogout(param1:_SafeCls_1707) : void
      {
         var _loc2_:String = _SafeStr_4617.getProperty("logout.url");
         if(_loc2_.length > 0)
         {
            _loc2_ = setReasonProperty(_loc2_,param1.reasonString);
            _loc2_ = setOriginProperty(_loc2_);
            _loc2_ += "&id=" + param1.reason;
            if(_SafeStr_4617.context.configuration.getInteger("spaweb",0) == 1)
            {
               HabboWebTools.sendDisconnectToWeb(param1.reason,param1.reasonString);
            }
            else
            {
               HabboWebTools.openWebPage(_loc2_,"_self");
            }
         }
      }
      
      private function setOriginProperty(param1:String) : String
      {
         if(param1.indexOf("%origin%") != -1)
         {
            return param1.replace("%origin%",_SafeStr_4617.getProperty("flash.client.origin"));
         }
         return param1;
      }
      
      private function onConnectionDisconnected(param1:Event) : void
      {
         var _loc2_:String = null;
         if(_SafeStr_4617.isRoomViewerMode)
         {
            return;
         }
         if(_handshakeInProgress)
         {
            _SafeStr_4617.dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_HANDSHAKE_FAIL");
         }
         if(ExternalInterface.available)
         {
            ExternalInterface.call("FlashExternalInterface.logDisconnection","Communication failure, client disconnected.");
            if(param1.type == "close" && !_logoutInProgress)
            {
               _loc2_ = _SafeStr_4617.getProperty("logout.disconnect.url");
               _loc2_ = setOriginProperty(_loc2_);
               if(_SafeStr_4617.context.configuration.getInteger("spaweb",0) == 1)
               {
                  HabboWebTools.sendDisconnectToWeb(-1,"HABBO_CONNECTION_EVENT_HANDSHAKE_FAIL");
               }
               else
               {
                  HabboWebTools.openWebPage(_loc2_,"_self");
               }
            }
         }
         if(param1.type == "close" && !_logoutInProgress)
         {
            _SafeStr_4617.disconnected(-3,"");
         }
      }
      
      private function generateRandomHexString(param1:uint = 16) : String
      {
         var _loc5_:int = 0;
         var _loc4_:* = 0;
         var _loc3_:String = null;
         var _loc2_:String = "";
         _loc5_ = 0;
         while(_loc5_ < param1)
         {
            _loc4_ = uint(Math.random() * 255);
            _loc3_ = _loc4_.toString(16);
            if(_loc3_.length < 2)
            {
               _loc3_ = "0" + _loc3_;
            }
            _loc2_ += _loc3_;
            _loc5_++;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_19 = "_a_-_---"
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_98 = "_-U1S"
 * @identifier _SafeCls_1707 = "_-OW"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2026 = "_-j1W"
 * @identifier _SafeCls_2089 = "_-R1Z"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2509 = "_-aZ"
 * @identifier _SafeCls_2548 = "_-71p"
 * @identifier _SafeCls_2893 = "_-Gb"
 * @identifier _SafeCls_2947 = "_-i1N"
 * @identifier _SafeCls_2990 = "_-B1R"
 * @identifier _SafeCls_3162 = "_-rA"
 * @identifier _SafeCls_3229 = "_-MJ"
 * @identifier _SafeCls_3373 = "_-k1Z"
 * @identifier _SafeCls_3567 = "_-21W"
 * @identifier _SafeCls_3612 = "_-Vv"
 * @identifier _SafeCls_3650 = "_-11x"
 * @identifier _SafeCls_3669 = "_-a2z"
 * @identifier _SafeCls_3694 = "_-X19"
 * @identifier _SafeCls_3720 = "_-E27"
 * @identifier _SafeCls_3837 = "_-bU"
 * @identifier _SafeCls_3935 = "_-JY"
 * @identifier _SafeCls_3940 = "_-a1N"
 * @identifier _SafeCls_3945 = "_-M1s"
 * @identifier _SafeCls_3993 = "_-14"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1712 = "_-kO"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_2018 = "_-I1B"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafePkg_3838 = "_-32A"
 * @identifier _SafePkg_3941 = "_-jn"
 * @identifier _SafeStr_40 = "_a_--_--"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_5854 = "_-O13"
 */
