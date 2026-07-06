package com.sulake.core.communication.connection
{
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.communication._SafeCls_292;
   import com.sulake.core.communication.encryption.IEncryption;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageConfiguration;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.communication.messages.IPreEncryptionMessage;
   import com.sulake.core.communication.messages._SafeCls_3884;
   import com.sulake.core.communication.wireformat._SafeCls_3863;
   import com.sulake.core.communication.wireformat._SafeCls_2696;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils.ClassUtils;
   import com.sulake.core.utils.ErrorReportStorage;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.Socket;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1933 extends EventDispatcherWrapper implements IConnection, _SafeCls_47
   {
      
      public static const DEFAULT_SOCKET_TIMEOUT:int = 10000;
      
      private var _SafeStr_4630:Socket;
      
      private var _SafeStr_4960:Timer;
      
      private var _SafeStr_6345:int;
      
      private var _SafeStr_4859:ByteArray;
      
      private var _SafeStr_6646:_SafeCls_2696;
      
      private var _SafeStr_6229:IEncryption;
      
      private var _SafeStr_6483:IEncryption;
      
      private var _SafeStr_5419:_SafeCls_3884;
      
      private var _communicationManager:_SafeCls_292;
      
      private var _SafeStr_5021:_SafeCls_74;
      
      private var _SafeStr_8578:Boolean;
      
      private var _configurationReady:Boolean;
      
      private var _pendingClientMessages:Vector.<IMessageComposer>;
      
      private var _pendingServerMessages:Vector.<IMessageDataWrapper>;
      
      private var _lastProcessedMessage:IMessageDataWrapper;
      
      public function _SafeCls_1933(param1:_SafeCls_292, param2:_SafeCls_74)
      {
         super();
         _communicationManager = param1;
         _SafeStr_5419 = new _SafeCls_3884();
         _SafeStr_6646 = new _SafeCls_3863();
         createSocket();
         _SafeStr_4960 = new Timer(10000,1);
         _SafeStr_4960.addEventListener("timer",onTimeOutTimer);
         _SafeStr_5021 = param2;
      }
      
      private static function getKeyValue(param1:Array, param2:int) : String
      {
         var _loc5_:String = "";
         for each(var _loc3_ in param1)
         {
            for each(var _loc4_ in _loc3_)
            {
               _loc5_ += String.fromCharCode(65290 - _loc4_ + param2--);
            }
         }
         return _loc5_;
      }
      
      public function addListener(param1:String, param2:Function) : void
      {
         addEventListener(param1,param2);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            disposeSocket();
            if(_SafeStr_4960)
            {
               _SafeStr_4960.stop();
               _SafeStr_4960.removeEventListener("timer",onTimeOutTimer);
            }
            _SafeStr_4960 = null;
            _SafeStr_4859 = null;
            _SafeStr_5021 = null;
            _SafeStr_6229 = null;
            _SafeStr_6483 = null;
            _SafeStr_6646 = null;
            if(_SafeStr_5419)
            {
               _SafeStr_5419.dispose();
            }
            _SafeStr_5419 = null;
            _communicationManager = null;
            _SafeStr_5021 = null;
            _lastProcessedMessage = null;
            super.dispose();
         }
      }
      
      public function createSocket() : void
      {
         disposeSocket();
         _SafeStr_4859 = new ByteArray();
         _SafeStr_6483 = null;
         _SafeStr_6229 = null;
         _SafeStr_4630 = new Socket();
         _SafeStr_4630.addEventListener("connect",onConnect);
         _SafeStr_4630.addEventListener("complete",onComplete);
         _SafeStr_4630.addEventListener("close",onClose);
         _SafeStr_4630.addEventListener("socketData",onRead);
         _SafeStr_4630.addEventListener("securityError",onSecurityError);
         _SafeStr_4630.addEventListener("ioError",onIOError);
      }
      
      private function disposeSocket() : void
      {
         if(_SafeStr_4630)
         {
            _SafeStr_4630.removeEventListener("connect",onConnect);
            _SafeStr_4630.removeEventListener("complete",onComplete);
            _SafeStr_4630.removeEventListener("close",onClose);
            _SafeStr_4630.removeEventListener("socketData",onRead);
            _SafeStr_4630.removeEventListener("securityError",onSecurityError);
            _SafeStr_4630.removeEventListener("ioError",onIOError);
            if(_SafeStr_4630.connected)
            {
               _SafeStr_4630.close();
            }
            _SafeStr_4630 = null;
         }
      }
      
      [SecureSWF(controlFlow="20",codeWrap="maximum",rename="true",slr="true")]
      public function init(param1:String, param2:uint = 0, param3:Boolean = true) : Boolean
      {
         if(_SafeStr_5021)
         {
            _SafeStr_5021.connectionInit(param1,param2);
         }
         _SafeStr_4960.start();
         _SafeStr_6345 = getTimer();
         _SafeStr_4630.connect(param1 + (param3 ? "?TCP_NODELAY" : ""),param2);
         return true;
      }
      
      public function set timeout(param1:int) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4960.delay = param1;
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_5419.registerMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_5419.unregisterMessageEvent(param1);
      }
      
      public function isAuthenticated() : void
      {
         _SafeStr_8578 = true;
      }
      
      public function isConfigured() : void
      {
         var _loc1_:int = 0;
         var _loc3_:Array = null;
         _configurationReady = true;
         if(_pendingServerMessages)
         {
            for each(var _loc4_ in _pendingServerMessages)
            {
               _loc1_ = _loc4_.getID();
               _loc3_ = parseReceivedMessage(_loc4_);
               if(_loc3_ != null)
               {
                  handleReceivedMessage(_loc1_,_loc3_);
               }
            }
         }
         if(_pendingClientMessages)
         {
            for each(var _loc2_ in _pendingClientMessages)
            {
               send(_loc2_);
            }
            _pendingClientMessages = null;
         }
         _pendingClientMessages = new Vector.<IMessageComposer>(0);
         _pendingServerMessages = new Vector.<IMessageDataWrapper>(0);
      }
      
      [SecureSWF(controlFlow="20",codeWrap="maximum",rename="true")]
      public function send(param1:IMessageComposer) : Boolean
      {
         if(disposed)
         {
            return false;
         }
         if(_SafeStr_8578 && !_configurationReady)
         {
            if(_pendingClientMessages == null)
            {
               _pendingClientMessages = new Vector.<IMessageComposer>(0);
            }
            _pendingClientMessages.push(param1);
            return false;
         }
         var _loc4_:int = _SafeStr_5419.getMessageIDForComposer(param1);
         if(_loc4_ < 0)
         {
            return false;
         }
         var _loc2_:Array = param1.getMessageArray();
         var _loc3_:ByteArray = _SafeStr_6646.encode(_loc4_,_loc2_);
         if(_SafeStr_5021)
         {
            _SafeStr_5021.messageSent(String(_loc4_));
         }
         if(_SafeStr_6229 == null)
         {
            return false;
         }
         if(_SafeStr_4630.connected)
         {
            _SafeStr_6229.encipher(_loc3_);
            _SafeStr_4630.writeBytes(_loc3_);
            _SafeStr_4630.flush();
            return true;
         }
         return false;
      }
      
      [SecureSWF(controlFlow="20",codeWrap="maximum",rename="true")]
      public function sendUnencrypted(param1:IMessageComposer) : Boolean
      {
         if(disposed)
         {
            return false;
         }
         var _loc4_:int = _SafeStr_5419.getMessageIDForComposer(param1);
         if(_loc4_ < 0)
         {
            return false;
         }
         var _loc2_:Array = param1.getMessageArray();
         var _loc3_:ByteArray = _SafeStr_6646.encode(_loc4_,_loc2_);
         var _loc6_:String = getQualifiedClassName(param1);
         var _loc5_:Class = getDefinitionByName(_loc6_) as Class;
         if(!ClassUtils.implementsInterface(_loc5_,IPreEncryptionMessage))
         {
            return false;
         }
         if(_SafeStr_5021)
         {
            _SafeStr_5021.messageSent(String(_loc4_));
         }
         if(_SafeStr_4630.connected)
         {
            _SafeStr_4630.writeBytes(_loc3_);
            _SafeStr_4630.flush();
            return true;
         }
         return false;
      }
      
      public function setEncryption(param1:IEncryption, param2:IEncryption) : void
      {
         _SafeStr_6229 = param1;
         _SafeStr_6483 = param2;
      }
      
      public function registerMessageClasses(param1:IMessageConfiguration) : void
      {
         _SafeStr_5419.registerMessages(param1);
      }
      
      private function processData() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         _loc1_ = splitReceivedMessages();
         for each(_lastProcessedMessage in _loc1_)
         {
            _loc2_ = _lastProcessedMessage.getID();
            if(_SafeStr_5021)
            {
               _SafeStr_5021.messageReceived(String(_loc2_));
            }
            if(_SafeStr_8578 && !_configurationReady)
            {
               if(_pendingServerMessages == null)
               {
                  _pendingServerMessages = new Vector.<IMessageDataWrapper>(0);
               }
               _pendingServerMessages.push(_lastProcessedMessage);
            }
            else
            {
               _loc3_ = parseReceivedMessage(_lastProcessedMessage);
               if(_loc3_ != null)
               {
                  handleReceivedMessage(_loc2_,_loc3_);
               }
            }
         }
      }
      
      [SecureSWF(controlFlow="0")]
      public function processReceivedData() : void
      {
         if(disposed)
         {
            return;
         }
         try
         {
            processData();
         }
         catch(e:Error)
         {
            if(_SafeStr_5021 && _lastProcessedMessage)
            {
               _SafeStr_5021.messageParseError(_lastProcessedMessage);
            }
            if(!disposed)
            {
               throw e;
            }
         }
      }
      
      private function splitReceivedMessages() : Array
      {
         var _loc1_:ByteArray = null;
         _SafeStr_4859.position = 0;
         if(_SafeStr_4859.bytesAvailable == 0)
         {
            return [];
         }
         var _loc2_:Array = _SafeStr_6646.splitMessages(_SafeStr_4859,this);
         if(_SafeStr_4859.bytesAvailable == 0)
         {
            _SafeStr_4859 = new ByteArray();
         }
         else if(_SafeStr_4859.position > 0)
         {
            _loc1_ = new ByteArray();
            _loc1_.writeBytes(_SafeStr_4859,_SafeStr_4859.position);
            _SafeStr_4859 = _loc1_;
         }
         return _loc2_;
      }
      
      private function parseReceivedMessage(param1:IMessageDataWrapper) : Array
      {
         var _loc2_:IMessageParser = null;
         var _loc3_:Array = _SafeStr_5419.getMessageEventsForID(param1.getID());
         if(_loc3_ != null)
         {
            _loc2_ = (_loc3_[0] as IMessageEvent).parser;
            try
            {
               _loc2_.flush();
               _loc2_.parse(param1);
            }
            catch(e:Error)
            {
               _SafeCls_48.crash(getKeyValue([[65220,65192,65183,65179],[65185,65185,65252,65167],[65171,65249,65168,65182],[65164,65162,65175,65243],[65169,65163,65173,65160],[65161,65164,65158,65164],[65234,65156,65163,65148],[65147,65164,65157,65158],[65226,65140,65141,65150,65144,65150]],0) + getQualifiedClassName(_loc2_),e.errorID,e);
            }
         }
         return _loc3_;
      }
      
      private function handleReceivedMessage(param1:int, param2:Array) : void
      {
         for each(var _loc3_ in param2)
         {
            _loc3_.connection = this;
            _loc3_.callback.call(null,_loc3_);
         }
      }
      
      public function get connected() : Boolean
      {
         if(_SafeStr_4630 == null)
         {
            return false;
         }
         return _SafeStr_4630.connected;
      }
      
      public function close() : void
      {
         if(_SafeStr_4630 == null)
         {
            return;
         }
         try
         {
            _SafeStr_4630.close();
         }
         catch(e:Error)
         {
         }
      }
      
      private function onRead(param1:ProgressEvent) : void
      {
         if(_SafeStr_4630 == null)
         {
            return;
         }
         _SafeStr_4859.position = _SafeStr_4859.length;
         _SafeStr_4630.readBytes(_SafeStr_4859,_SafeStr_4859.position);
      }
      
      public function getServerToClientEncryption() : IEncryption
      {
         return _SafeStr_6483;
      }
      
      private function onConnect(param1:Event) : void
      {
         _SafeStr_4960.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65182],[65182,65249,65175,65169,65246]],0) + (getTimer() - _SafeStr_6345));
         dispatchEvent(param1);
      }
      
      private function onClose(param1:Event) : void
      {
         _SafeStr_4960.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65223,65181,65177,65172],[65185,65185,65252,65178],[65172,65249]],0) + (getTimer() - _SafeStr_6345));
         dispatchEvent(param1);
      }
      
      private function onComplete(param1:Event) : void
      {
         _SafeStr_4960.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65223,65178,65179,65175],[65178,65184,65168,65182],[65182,65249,65175,65169,65246]],0) + (getTimer() - _SafeStr_6345));
         dispatchEvent(param1);
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         _SafeStr_4960.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65207,65188,65189,65170],[65172,65180,65168,65162],[65213,65167,65166,65168],[65164,65245,65171,65165,65242]],0) + (getTimer() - _SafeStr_6345));
         dispatchEvent(param1);
      }
      
      private function onIOError(param1:IOErrorEvent) : void
      {
         _SafeStr_4960.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65217,65210,65219,65173],[65172,65174,65170,65251],[65177,65171,65248]],0) + (getTimer() - _SafeStr_6345));
         switch(param1.type)
         {
            case "ioError":
            case "diskError":
            case "networkError":
            case "verifyError":
         }
         dispatchEvent(param1);
      }
      
      private function onTimeOutTimer(param1:TimerEvent) : void
      {
         _SafeStr_4960.stop();
         ErrorReportStorage.addDebugData(getKeyValue([[65223,65178,65178,65177],[65185,65186,65168,65178],[65171,65171,65196,65174],[65169,65176,65162]],0),getKeyValue([[65206,65184,65179,65186],[65207,65168,65168,65251],[65177,65171,65248,65247]],0) + (getTimer() - _SafeStr_6345));
         var _loc2_:IOErrorEvent = new IOErrorEvent("ioError");
         _loc2_.text = getKeyValue([[65207,65178,65189,65180],[65185,65169,65252,65199],[65177,65172,65179,65168],[65161,65161,65244,65235]],0) + _SafeStr_4960.delay + getKeyValue([[65258,65180,65173,65246],[65240,65253,65204,65172],[65167,65166,65175,65181],[65170,65176,65244,65205],[65169,65159,65171,65152],[65173,65161,65160,65221]],0);
         dispatchEvent(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_74 = "_-sj"
 * @identifier _SafeCls_292 = "_-Ua"
 * @identifier _SafeCls_1933 = "_-P19"
 * @identifier _SafeCls_2696 = "_-w1y"
 * @identifier _SafeCls_3863 = "_-Hv"
 * @identifier _SafeCls_3884 = "_-zX"
 * @identifier _SafeStr_4630 = "_-H1B"
 * @identifier _SafeStr_4859 = "_-dh"
 * @identifier _SafeStr_4960 = "_-21C"
 * @identifier _SafeStr_5021 = "_-923"
 * @identifier _SafeStr_5419 = "_-u1g"
 * @identifier _SafeStr_6229 = "_-F1m"
 * @identifier _SafeStr_6345 = "_-o15"
 * @identifier _SafeStr_6483 = "_-H2G"
 * @identifier _SafeStr_6646 = "_-7y"
 * @identifier _SafeStr_8578 = "_-k1U"
 */
