package com.sulake.habbo.communication.demo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window._SafeCls_62;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2568;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.CommunicationUtils;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.Socket;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2717 extends EventDispatcherWrapper
   {
      
      public static const ENVIRONMENT_SELECTED_EVENT:String = "ENVIRONMENT_SELECTED_EVENT";
      
      private var _SafeStr_6388:_SafeCls_49;
      
      private var _windowManager:_SafeCls_62;
      
      private var _SafeStr_8693:_SafeCls_76;
      
      private var _SafeStr_9407:_SafeCls_1728;
      
      private var _SafeStr_5779:int;
      
      private var _SafeStr_5073:_SafeCls_2568;
      
      private var _SafeStr_7939:String;
      
      public function _SafeCls_2717(param1:_SafeCls_2568, param2:_SafeCls_49, param3:_SafeCls_62, param4:_SafeCls_76)
      {
         super();
         _SafeStr_6388 = param2;
         _windowManager = param3;
         _SafeStr_8693 = param4;
         _SafeStr_5073 = param1;
         init();
      }
      
      public function get selectedEnvironment() : String
      {
         return _SafeStr_7939;
      }
      
      override public function dispose() : void
      {
         _SafeStr_5073 = null;
         super.dispose();
      }
      
      private function getAvailableEnvironments() : Array
      {
         return _SafeStr_6388.getProperty("live.environment.list").split("/");
      }
      
      private function createListItem(param1:String) : _SafeCls_1728
      {
         var _loc2_:XmlAsset = _SafeStr_8693.getAssetByName(param1) as XmlAsset;
         return _windowManager.buildFromXML(_loc2_.content as XML);
      }
      
      private function init() : void
      {
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_1828 = null;
         _SafeStr_9407 = createListItem("login_environment_list_item");
         var _loc3_:Array = getAvailableEnvironments();
         var _loc1_:String = CommunicationUtils.readSOLString("environment");
         _loc1_ = _loc1_ == null ? "d63" : _loc1_;
         var _loc4_:Array = getEnvironmentNames(_loc3_);
         _SafeStr_7939 = _loc1_;
         var _loc7_:int = _SafeStr_5073.numMenuItems;
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            _SafeStr_5073.removeMenuItemAt(0);
            _loc5_++;
         }
         for each(var _loc2_ in _loc4_)
         {
            _loc6_ = _SafeStr_9407.clone() as _SafeCls_1828;
            _loc6_.findChildByName("title").caption = _loc2_;
            _SafeStr_5073.addMenuItem(_loc6_);
         }
         _SafeStr_5073.selection = _loc3_.indexOf(_loc1_);
         _SafeStr_5073.procedure = dropMenuEventHandler;
         _SafeStr_5779 = -1;
         testEnvironmentAvailable(false);
      }
      
      private function testEnvironmentAvailable(param1:Boolean) : void
      {
         var environmentIds:Array;
         var window:_SafeCls_1828;
         var environment:String;
         var host:String;
         var ports:Array;
         var socket:Socket;
         var lastEnvironmentConnected:Boolean = param1;
         if(_disposed || _SafeStr_5073 == null || Boolean(_SafeStr_5073.disposed))
         {
            return;
         }
         environmentIds = getAvailableEnvironments();
         if(_SafeStr_5073 && _SafeStr_5779 > -1 && _SafeStr_5779 < _SafeStr_5073.numMenuItems)
         {
            window = _SafeStr_5073.getMenuItemAt(_SafeStr_5779) as _SafeCls_1828;
            (window.findChildByName("icon") as IStaticBitmapWrapperWindow).assetUri = lastEnvironmentConnected ? "help_accept_icon" : "help_decline_icon";
         }
         _SafeStr_5779 = _SafeStr_5779 + 1;
         if(_SafeStr_5779 >= environmentIds.length)
         {
            return;
         }
         environment = environmentIds[_SafeStr_5779];
         host = _SafeStr_6388.getProperty("connection.info.host." + environment);
         ports = _SafeStr_6388.getProperty("connection.info.port." + environment).split(",");
         socket = new Socket();
         socket.addEventListener("connect",function(param1:Event):void
         {
            (param1.target as Socket).close();
            testEnvironmentAvailable(true);
         });
         socket.addEventListener("complete",function(param1:Event):void
         {
            (param1.target as Socket).close();
         });
         socket.addEventListener("close",function(param1:Event):void
         {
            (param1.target as Socket).close();
         });
         socket.addEventListener("socketData",function(param1:ProgressEvent):void
         {
            (param1.target as Socket).close();
         });
         socket.addEventListener("securityError",function(param1:SecurityErrorEvent):void
         {
            (param1.target as Socket).close();
            testEnvironmentAvailable(false);
         });
         socket.addEventListener("ioError",function(param1:IOErrorEvent):void
         {
            (param1.target as Socket).close();
            testEnvironmentAvailable(false);
         });
         socket.connect(host,ports[0]);
      }
      
      private function getEnvironmentNames(param1:Array) : Array
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            _loc3_.push(getEnvironmentName(_loc2_));
         }
         return _loc3_;
      }
      
      public function getEnvironmentName(param1:String) : String
      {
         var _loc3_:String = param1;
         var _loc2_:String = "connection.info.name." + param1;
         if(_SafeStr_6388.propertyExists(_loc2_))
         {
            _loc3_ = _SafeStr_6388.getProperty(_loc2_);
         }
         else
         {
            _SafeCls_51.log("Could not find name for environment: " + param1);
         }
         return _loc3_;
      }
      
      private function dropMenuEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_SELECTED")
         {
            return;
         }
         var _loc4_:Array = getAvailableEnvironments();
         var _loc5_:int = _SafeStr_5073.selection;
         var _loc3_:String = _loc4_[_loc5_];
         _SafeStr_7939 = _loc3_;
         dispatchEvent(new Event("ENVIRONMENT_SELECTED_EVENT"));
         param1.stopPropagation();
         param1.stopImmediatePropagation();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_62 = "_-nD"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2568 = "_-I2q"
 * @identifier _SafeCls_2717 = "_-82B"
 * @identifier _SafeStr_5073 = "_-G1L"
 * @identifier _SafeStr_5779 = "_-Zx"
 * @identifier _SafeStr_6388 = "_-62i"
 * @identifier _SafeStr_7939 = "_-c8"
 * @identifier _SafeStr_8693 = "_-71h"
 * @identifier _SafeStr_9407 = "_-lI"
 */
