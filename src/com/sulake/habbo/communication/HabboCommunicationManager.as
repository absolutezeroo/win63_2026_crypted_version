package com.sulake.habbo.communication
{
   import _SafePkg_1712._SafeCls_1827;
   import com.hurlant.math.BigInteger;
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication._SafeCls_292;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.connection._SafeCls_74;
   import com.sulake.core.communication.encryption.IEncryption;
   import com.sulake.core.communication.handshake._SafeCls_2089;
   import com.sulake.core.communication.messages.IMessageConfiguration;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.habbo.communication.encryption.ArcFour;
   import com.sulake.habbo.communication.encryption.DiffieHellman;
   import com.sulake.iid.IIDCoreCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class HabboCommunicationManager extends _SafeCls_50 implements _SafeCls_73, _SafeCls_74
   {
      
      private static const DEFAULT_CONNECTION_ATTEMPTS:int = 2;
      
      private var _communication:_SafeCls_292;
      
      private var _messages:IMessageConfiguration = new _SafeCls_2046();
      
      private var _SafeStr_8832:String = "";
      
      private var _SafeStr_5339:Array = [];
      
      private var _SafeStr_9058:Boolean = true;
      
      private var _SafeStr_5111:int = -1;
      
      private var _SafeStr_8537:Timer = new Timer(100,1);
      
      private var _SafeStr_5925:int = 1;
      
      private var _SafeStr_4723:String = "";
      
      private var _SafeStr_9938:Boolean = false;
      
      private var _SafeStr_9806:Boolean = false;
      
      private var _a4:Array = [65191,65178,65178,65177,65185];
      
      private var _SafeStr_5912:Array = [];
      
      private var _SafeStr_5441:_SafeCls_1762;
      
      private var _SafeStr_4568:IConnection;
      
      private var _mode:int = 0;
      
      private var _requiresInitialRetryAttempt:Boolean = true;
      
      public function HabboCommunicationManager(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         param1.events.addEventListener("unload",unloading);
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
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDCoreCommunicationManager(),function(param1:_SafeCls_292):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboConfigurationManager(),null,false,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }])]);
      }
      
      private function onAuthenticated(param1:Event) : void
      {
         _SafeStr_4568.isAuthenticated();
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         _SafeStr_4568.isConfigured();
      }
      
      public function disconnect() : void
      {
         if(_SafeStr_4568)
         {
            _SafeStr_4568.close();
         }
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_4568;
      }
      
      public function get mode() : int
      {
         return 0;
      }
      
      public function set mode(param1:int) : void
      {
         _mode = param1;
      }
      
      public function get port() : int
      {
         if(_SafeStr_5339.length == 0 || _SafeStr_5111 < 0 || _SafeStr_5111 >= _SafeStr_5339.length)
         {
            return 0;
         }
         return _SafeStr_5339[_SafeStr_5111];
      }
      
      public function get suggestedLoginActions() : Array
      {
         return _SafeStr_5912;
      }
      
      public function set suggestedLoginActions(param1:Array) : void
      {
         _SafeStr_5912 = param1;
      }
      
      override protected function initComponent() : void
      {
         context.events.addEventListener("HABBO_CONNECTION_EVENT_AUTHENTICATED",onAuthenticated);
         _SafeStr_4568 = _communication.createConnection(this);
         _SafeStr_4568.registerMessageClasses(_messages);
         _SafeStr_4568.addListener("ioError",onIOError);
         _SafeStr_4568.addListener("securityError",onSecurityError);
         _SafeStr_4568.addListener("connect",onConnect);
         updateHostParameters();
         if(_SafeStr_9806)
         {
            nextPort();
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_4568)
         {
            _SafeStr_4568.dispose();
            _SafeStr_4568 = null;
         }
         if(_SafeStr_5441)
         {
            _SafeStr_5441.dispose();
            _SafeStr_5441 = null;
         }
         super.dispose();
      }
      
      public function updateHostParameters() : void
      {
         var _loc6_:String = null;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc10_:Array = [65162,65162,65158,65155];
         var _loc9_:Array = [65234,65174,65168,65175,65165,65229];
         var _loc2_:Array = [65170,65162,65157,65155];
         var _loc1_:Array = [65186,65168,65178,65171,65171];
         var _loc5_:String = getProperty(getKeyValue([_a4,_loc1_,_loc9_,_loc2_],0),null);
         if(_loc5_ == null)
         {
            _SafeCls_48.crash(getKeyValue([_a4,_loc1_,_loc9_,_loc2_],0),30);
            return;
         }
         _loc4_ = [];
         _loc7_ = 1;
         while(_loc7_ < 5)
         {
            _loc5_ = _loc5_.substring(0,_loc5_.length - _loc7_);
            switch(_loc7_ - 1)
            {
               case 0:
                  _loc4_.push(_a4);
                  break;
               case 1:
                  _loc4_.push(_loc1_);
                  break;
               case 2:
                  _loc4_.push(_loc9_);
                  break;
               case 3:
                  _loc4_.push(_loc10_);
            }
            _loc7_++;
         }
         _loc6_ = getProperty(getKeyValue(_loc4_,0),null);
         if(_loc6_ == null)
         {
            _SafeCls_48.crash(getKeyValue([_a4,_loc1_,_loc9_,_loc10_],0),30);
            return;
         }
         _SafeStr_5339 = [];
         var _loc8_:Array = _loc6_.split(",");
         for each(var _loc3_ in _loc8_)
         {
            _SafeStr_5339.push(parseInt(_loc3_.replace(" ","")));
         }
         _SafeStr_8832 = _loc5_;
      }
      
      public function renewSocket() : void
      {
         _SafeStr_5925 = 1;
         _requiresInitialRetryAttempt = true;
         if(_SafeStr_4568 != null)
         {
            _SafeStr_4568.createSocket();
         }
      }
      
      public function initConnection(param1:String) : void
      {
         var _loc2_:String = param1;
         if("habbo" === _loc2_)
         {
            if(_SafeStr_4568 == null)
            {
               _SafeCls_48.crash("Tried to connect to proxy but connection was null",30);
               return;
            }
            _SafeStr_9806 = true;
            if(allRequiredDependenciesInjected)
            {
               nextPort();
            }
         }
      }
      
      public function addHabboConnectionMessageEvent(param1:IMessageEvent) : IMessageEvent
      {
         if(_SafeStr_4568)
         {
            _SafeStr_4568.addMessageEvent(param1);
         }
         return param1;
      }
      
      public function removeHabboConnectionMessageEvent(param1:IMessageEvent) : void
      {
         if(_SafeStr_4568)
         {
            _SafeStr_4568.removeMessageEvent(param1);
         }
      }
      
      public function connectionInit(param1:String, param2:int) : void
      {
         ErrorReportStorage.setParameter("host",param1);
         ErrorReportStorage.setParameter("port",String(param2));
      }
      
      public function messageReceived(param1:String) : void
      {
         ErrorReportStorage.setParameter("rece_msg_time",String(new Date().getTime()));
         if(_SafeStr_4723.length > 0)
         {
            _SafeStr_4723 += ",R:" + param1;
         }
         else
         {
            _SafeStr_4723 = "R:" + param1;
         }
         if(_SafeStr_4723.length > 150)
         {
            _SafeStr_4723 = _SafeStr_4723.substring(_SafeStr_4723.length - 150);
         }
      }
      
      public function messageSent(param1:String) : void
      {
         ErrorReportStorage.setParameter("sent_msg_time",String(new Date().getTime()));
         if(_SafeStr_4723.length > 0)
         {
            _SafeStr_4723 += ",S:" + param1;
         }
         else
         {
            _SafeStr_4723 = "S:" + param1;
         }
         if(_SafeStr_4723.length > 150)
         {
            _SafeStr_4723 = _SafeStr_4723.substring(_SafeStr_4723.length - 150);
         }
      }
      
      public function messageParseError(param1:IMessageDataWrapper) : void
      {
         ErrorReportStorage.setParameter("sent_msg_data",(param1 as Object).toString());
         ErrorReportStorage.addDebugData("MESSAGE_QUEUE",_SafeStr_4723);
      }
      
      public function setMessageQueueErrorDebugData() : void
      {
         ErrorReportStorage.addDebugData("MESSAGE_QUEUE",_SafeStr_4723);
      }
      
      public function initializeEncryption() : IEncryption
      {
         return new ArcFour();
      }
      
      public function set tcpNoDelay(param1:Boolean) : void
      {
         _SafeStr_9058 = param1;
      }
      
      public function initializeKeyExchange(param1:BigInteger, param2:BigInteger) : _SafeCls_2089
      {
         return new DiffieHellman(param1,param2);
      }
      
      private function nextPort() : void
      {
         var _loc1_:int = 0;
         if(!_SafeStr_4568)
         {
            return;
         }
         if(_SafeStr_4568.connected)
         {
            return;
         }
         _SafeStr_5111 = _SafeStr_5111 + 1;
         if(_SafeStr_5111 >= _SafeStr_5339.length)
         {
            ErrorReportStorage.addDebugData("ConnectionRetry","Connection attempt " + _SafeStr_5925);
            _SafeStr_5925 = _SafeStr_5925 + 1;
            _loc1_ = 2;
            if(_SafeStr_5339.length == 1)
            {
               _loc1_++;
            }
            if(_SafeStr_5925 > _loc1_)
            {
               if(_SafeStr_9938)
               {
                  return;
               }
               _SafeStr_9938 = true;
               _SafeCls_48.error("Connection failed to host and ports",true,30);
               return;
            }
            _SafeStr_5111 = 0;
         }
         _SafeStr_4568.timeout = _SafeStr_5925 * 10000;
         _SafeStr_4568.init(_SafeStr_8832 + getKeyValue([[65244,65185,65191,65189,65188],[65174,65238,65184],[65171,65172]],0),_SafeStr_5339[_SafeStr_5111],_SafeStr_9058);
         if(_requiresInitialRetryAttempt)
         {
            _SafeStr_5111 = _SafeStr_5111 - 1;
            _requiresInitialRetryAttempt = false;
         }
      }
      
      private function tryNextPort() : void
      {
         _SafeStr_8537.addEventListener("timer",onTryNextPort);
         _SafeStr_8537.start();
      }
      
      private function unloading(param1:Event) : void
      {
         if(_SafeStr_4568)
         {
            _SafeStr_4568.send(new _SafeCls_1827());
         }
      }
      
      private function onIOError(param1:IOErrorEvent) : void
      {
         switch(param1.type)
         {
            case "ioError":
            case "diskError":
            case "networkError":
            case "verifyError":
         }
         ErrorReportStorage.addDebugData("Communication IO Error","IOError " + param1.type + " on connect: " + param1.text + ". Port was " + _SafeStr_5339[_SafeStr_5111]);
         tryNextPort();
      }
      
      private function onConnect(param1:Event) : void
      {
         ErrorReportStorage.addDebugData("Connection","Connected with " + _SafeStr_5925 + " attempts");
      }
      
      private function onTryNextPort(param1:TimerEvent) : void
      {
         nextPort();
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         ErrorReportStorage.addDebugData("Communication Security Error","SecurityError on connect: " + param1.text + ". Port was " + _SafeStr_5339[_SafeStr_5111]);
         tryNextPort();
      }
      
      public function createHabboWebApiSession(param1:_SafeCls_83, param2:String) : _SafeCls_1762
      {
         if(_SafeStr_5441 != null)
         {
            resetHabboWebApiSession();
         }
         var _loc3_:HabboWebApiSession = new HabboWebApiSession(param2);
         _loc3_.addListener(param1);
         _SafeStr_5441 = _loc3_;
         events.dispatchEvent(new Event("HABBO_POCKET_SESSION_CREATED"));
         return _loc3_;
      }
      
      public function getHabboWebApiSession() : _SafeCls_1762
      {
         return _SafeStr_5441;
      }
      
      public function resetHabboWebApiSession() : void
      {
         if(_SafeStr_5441)
         {
            _SafeStr_5441.dispose();
            _SafeStr_5441 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_74 = "_-sj"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_83 = "_-813"
 * @identifier _SafeCls_292 = "_-Ua"
 * @identifier _SafeCls_1762 = "_-N1N"
 * @identifier _SafeCls_1827 = "_-O6"
 * @identifier _SafeCls_2046 = "_-DG"
 * @identifier _SafeCls_2089 = "_-R1Z"
 * @identifier _SafePkg_1712 = "_-kO"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_4723 = "_-o1a"
 * @identifier _SafeStr_5111 = "_-wo"
 * @identifier _SafeStr_5339 = "_-014"
 * @identifier _SafeStr_5441 = "_-ZI"
 * @identifier _SafeStr_5912 = "_-ul"
 * @identifier _SafeStr_5925 = "_-Hj"
 * @identifier _SafeStr_8537 = "_-J1k"
 * @identifier _SafeStr_8832 = "_-Z1O"
 * @identifier _SafeStr_9058 = "_-Q2x"
 * @identifier _SafeStr_9806 = "_-LO"
 * @identifier _SafeStr_9938 = "_-222"
 */
