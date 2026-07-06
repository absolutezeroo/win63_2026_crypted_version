package com.sulake.habbo.discord
{
   import _SafePkg_1917.DiscordPreferences;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.discord.DiscordRichPresence;
   import com.sulake.discord.events.DiscordRichPresenceEvent;
   import com.sulake.habbo.discord.habbo_activity.HabboActivityDetection;
   import com.sulake.habbo.discord.habbo_activity.HabboActivityState;
   import com.sulake.habbo.discord.settings.DiscordSettingsController;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.utils.DeBouncer;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import flash.events.StatusEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class HabboDiscordManager extends _SafeCls_50 implements _SafeCls_97
   {
      
      private static const REFRESH_TIMEOUT_MS:int = 10000;
      
      private static const ALLOWED_ENVIRONMENTS:Array = ["en","pt","fi","fr","de","nl","es","it","tr","s2","local"];
      
      private var _localization:_SafeCls_85;
      
      private var _SafeStr_5227:DiscordSettingsController;
      
      private var _SafeStr_5215:HabboActivityDetection;
      
      private const rpc:DiscordRichPresence = DiscordRichPresence.isSupported ? DiscordRichPresence.instance : null;
      
      private var _SafeStr_6850:Boolean;
      
      private var _SafeStr_6158:DeBouncer;
      
      private var _SafeStr_5693:Timer;
      
      private var _SafeStr_8092:Boolean = false;
      
      private var _lastDetails:String = null;
      
      private var _SafeStr_8128:String = null;
      
      private var _lastStartTime:int = -1;
      
      private var _startTime:int;
      
      public function HabboDiscordManager(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_6158 = new DeBouncer(1500,3000,updatePresence);
         _SafeStr_5227 = new DiscordSettingsController(this,param1,0,param3);
         _SafeStr_5215 = new HabboActivityDetection(this,param1,0,param3);
         _startTime = new Date().time / 1000;
         initialize();
         _SafeStr_5693 = new Timer(10000);
         _SafeStr_5693.addEventListener("timer",onPresenceTimer);
         _SafeStr_5693.start();
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         })]);
      }
      
      public function initialize() : void
      {
         if(rpc)
         {
            try
            {
               rpc.addJoinListener(function(param1:DiscordRichPresenceEvent):void
               {
               });
               rpc.addJoinRequestListener(function(param1:DiscordRichPresenceEvent):void
               {
               });
               rpc.addStatusListener(function(param1:StatusEvent):void
               {
                  if(disposed)
                  {
                     return;
                  }
                  if(param1.code == "DISCORD_CONNECTED")
                  {
                     if(_SafeStr_5227 != null)
                     {
                        _SafeStr_5227.onDiscordConnected();
                     }
                     _SafeStr_6850 = true;
                     tryUpdatePresence(true,true);
                  }
                  else if(param1.code == "DISCORD_SHUTDOWN")
                  {
                     _SafeStr_6850 = false;
                     tryUpdatePresence(true);
                  }
               });
               rpc.initialize("1440237225051947050");
            }
            catch(error:*)
            {
               _SafeCls_51.log("Failed to initialize discord rich presence: " + error);
            }
         }
      }
      
      public function tryUpdatePresence(param1:Boolean = false, param2:Boolean = false) : void
      {
         if(disposed || _SafeStr_6158 == null)
         {
            return;
         }
         if(param2)
         {
            _startTime = new Date().time / 1000;
         }
         _SafeStr_6158.trigger(param1);
      }
      
      private function get featureEnabled() : Boolean
      {
         return getBoolean("discord.enabled");
      }
      
      public function updatePresence() : void
      {
         var _loc1_:Boolean = false;
         var _loc11_:Boolean = false;
         var _loc2_:HabboActivityState = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc4_:String = null;
         var _loc3_:String = null;
         if(!rpc || !_SafeStr_6850 || !_SafeStr_5227 || !_SafeStr_5215 || !_localization || !featureEnabled)
         {
            return;
         }
         var _loc10_:DiscordPreferences = _SafeStr_5227.preferences;
         if(!_loc10_ || !_loc10_.showHabbo)
         {
            if(_SafeStr_8092)
            {
               try
               {
                  rpc.clearPresence();
               }
               catch(e:*)
               {
               }
            }
            _SafeStr_8092 = false;
            _lastDetails = null;
            _SafeStr_8128 = null;
            _lastStartTime = -1;
            return;
         }
         var _loc6_:String = getEnvironmentName();
         var _loc5_:String = _localization.getLocalizationWithParams("discord.rpc.details","","hotel_id",_loc6_);
         var _loc7_:String = null;
         if(_loc10_.shareActivity)
         {
            _loc1_ = _SafeStr_5215.isInRoom();
            _loc11_ = _SafeStr_5215.isInHiddenRoom();
            if(!_loc1_)
            {
               _loc7_ = _localization.getLocalization("discord.rpc.state.hotelview");
            }
            else if(_loc11_ && _loc10_.hideInHiddenRooms)
            {
               _loc7_ = _localization.getLocalization("discord.rpc.state.hidden");
            }
            else
            {
               _loc2_ = _SafeStr_5215.getCurrentRoomActivity();
               _loc8_ = _SafeStr_5215.getCurrentRoomName();
               _loc9_ = _loc2_.name;
               _loc4_ = _localization.getLocalization("discord.rpc.state.room." + _loc9_);
               if(_loc8_ == null || _loc8_.length == 0 || _loc4_ == null || _loc4_.length == 0)
               {
                  _loc7_ = null;
               }
               else
               {
                  _loc7_ = _localization.getLocalizationWithParams("discord.rpc.state.room","","noun",_loc4_,"room_name",_loc8_);
               }
            }
         }
         if(_loc5_ == _lastDetails && _loc7_ == _SafeStr_8128 && _startTime == _lastStartTime)
         {
            return;
         }
         try
         {
            if(_loc7_ != null && _loc7_.length > 0)
            {
               _loc3_ = getLink();
               if(_loc3_ != null)
               {
                  rpc.updatePresence({
                     "details":_loc5_,
                     "state":_loc7_,
                     "timestamps":{"start":_startTime},
                     "buttons":[{
                        "label":"Visit room",
                        "url":_loc3_
                     }]
                  });
               }
               else
               {
                  rpc.updatePresence({
                     "details":_loc5_,
                     "state":_loc7_,
                     "timestamps":{"start":_startTime}
                  });
               }
            }
            else
            {
               rpc.updatePresence({
                  "details":_loc5_,
                  "timestamps":{"start":_startTime}
               });
            }
            _lastDetails = _loc5_;
            _SafeStr_8128 = _loc7_;
            _lastStartTime = _startTime;
         }
         catch(e:*)
         {
         }
         _SafeStr_8092 = true;
      }
      
      private function getEnvironmentName() : String
      {
         var _loc1_:String = getProperty("environment.id");
         if(ALLOWED_ENVIRONMENTS.indexOf(_loc1_) == -1)
         {
            return "";
         }
         if(_loc1_ == "s2")
         {
            return "Sandbox";
         }
         _loc1_ = _loc1_.replace("pt","br");
         _loc1_ = _loc1_.replace("en","com");
         return _loc1_.toUpperCase();
      }
      
      private function getLink() : String
      {
         if(_SafeStr_5227 == null || _SafeStr_5227.preferences == null)
         {
            return null;
         }
         if(!_SafeStr_5227.preferences.allowJoining || !_SafeStr_5215.isInRoom() || _SafeStr_5215.roomId == -1)
         {
            return null;
         }
         var _loc1_:String = getProperty("environment.id");
         if(ALLOWED_ENVIRONMENTS.indexOf(_loc1_) == -1 || _loc1_ == "local")
         {
            return null;
         }
         return _localization.getLocalizationWithParams("navigator.embed.src","","roomId",_SafeStr_5215.roomId);
      }
      
      private function onPresenceTimer(param1:TimerEvent) : void
      {
         if(disposed || _SafeStr_5693 == null)
         {
            return;
         }
         tryUpdatePresence();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6850 = false;
         if(_SafeStr_5693 != null)
         {
            _SafeStr_5693.stop();
            _SafeStr_5693.removeEventListener("timer",onPresenceTimer);
            _SafeStr_5693 = null;
         }
         if(_SafeStr_5227 != null)
         {
            _SafeStr_5227.dispose();
            _SafeStr_5227 = null;
         }
         if(_SafeStr_5215 != null)
         {
            _SafeStr_5215.dispose();
            _SafeStr_5215 = null;
         }
         if(_SafeStr_6158 != null)
         {
            _SafeStr_6158.dispose();
            _SafeStr_6158 = null;
         }
         _localization = null;
         if(rpc)
         {
            try
            {
               rpc.shutdown();
               rpc.dispose();
            }
            catch(error:Error)
            {
            }
         }
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_97 = "_-t1R"
 * @identifier _SafePkg_1917 = "_-lu"
 * @identifier _SafeStr_5215 = "_-72O"
 * @identifier _SafeStr_5227 = "_-AF"
 * @identifier _SafeStr_5693 = "_-jt"
 * @identifier _SafeStr_6158 = "_-6t"
 * @identifier _SafeStr_6850 = "_-32l"
 * @identifier _SafeStr_8092 = "_-T2g"
 * @identifier _SafeStr_8128 = "_-42V"
 */
