package com.sulake.habbo.game.snowwar.ui
{
   import _SafePkg_2093._SafeCls_3649;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyPlayerData;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.SnowWarAnimatedWindowElement;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import com.sulake.habbo.localization._SafeCls_85;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class GameLobbyWindowCtrl implements _SafeCls_47, _SafeCls_67
   {
      
      private var _SafeStr_4684:GamesMainViewController;
      
      private var _SafeStr_4581:SnowWarEngine;
      
      private var _levelName:String;
      
      private var _numberOfTeams:int;
      
      private var _numberOfPlayers:int;
      
      private var _maxNumberOfPlayers:int;
      
      private var _SafeStr_4929:_SafeCls_1828;
      
      private var _SafeStr_5892:Timer;
      
      private var _SafeStr_5069:int = -1;
      
      private var _SafeStr_6075:int = -1;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_5806:_SafeCls_481;
      
      private var _SafeStr_5411:_SafeCls_481;
      
      public function GameLobbyWindowCtrl(param1:GamesMainViewController, param2:String, param3:int, param4:int)
      {
         super();
         _SafeStr_4684 = param1;
         _SafeStr_4581 = param1.gameEngine;
         _SafeStr_5806 = new _SafeCls_481();
         _SafeStr_5411 = new _SafeCls_481();
         _levelName = param2;
         _numberOfTeams = param3;
         _numberOfPlayers = numberOfPlayers;
         _maxNumberOfPlayers = param4;
      }
      
      private function createLobbyView() : void
      {
         var _loc3_:int = 0;
         _SafeStr_4929 = _SafeStr_4684.rootWindow.findChildByName("snowwar_lobby_cont") as _SafeCls_1828;
         _SafeStr_4929.center();
         _SafeStr_4929.findChildByName("cancel_link_region").procedure = onCancel;
         var _loc2_:IItemGridWindow = _SafeStr_4929.findChildByName("players_grid") as IItemGridWindow;
         var _loc4_:_SafeCls_1828 = WindowUtils.createWindow("snowwar_lobby_player") as _SafeCls_1828;
         _loc3_ = 0;
         while(_loc3_ < _maxNumberOfPlayers)
         {
            _loc2_.addGridItem(_loc4_.clone());
            _loc3_++;
         }
         _loc4_.dispose();
         _SafeStr_4929.visible = false;
      }
      
      private function createWindow(param1:String) : _SafeCls_1828
      {
         var _loc2_:XmlAsset = _SafeStr_4581.assets.getAssetByName(param1) as XmlAsset;
         return _SafeStr_4581.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1828;
      }
      
      private function onCancel(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         onClose(true);
         if(!_SafeStr_4581.gameCenterEnabled)
         {
            _SafeStr_4684.openMainWindow(true);
         }
         else
         {
            _SafeStr_4684.close(true);
         }
      }
      
      public function onClose(param1:Boolean) : void
      {
         if(param1)
         {
            _SafeStr_4581.communication.connection.send(new _SafeCls_3649());
         }
         disposeCountdownTimer();
         _SafeStr_6075 = -1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(!_SafeStr_4929)
         {
            createLobbyView();
         }
         _SafeStr_4929.visible = param1;
      }
      
      public function get visible() : Boolean
      {
         if(_SafeStr_4929)
         {
            return _SafeStr_4929.visible;
         }
         return false;
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
         if(_SafeStr_5411)
         {
            for each(var _loc1_ in _SafeStr_5411)
            {
               _loc1_.dispose();
            }
            _SafeStr_5411.dispose();
            _SafeStr_5411 = null;
         }
         if(_SafeStr_4929 != null)
         {
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
         }
         disposeCountdownTimer();
         if(_SafeStr_5806)
         {
            _SafeStr_5806.dispose();
            _SafeStr_5806 = null;
         }
         _SafeStr_6075 = -1;
      }
      
      private function disposeCountdownTimer() : void
      {
         if(_SafeStr_5892 != null)
         {
            _SafeStr_5892.removeEventListener("timer",onTick);
            _SafeStr_5892.stop();
            _SafeStr_5892 = null;
         }
         _SafeStr_5069 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function playerLeft(param1:int) : void
      {
         _SafeStr_5806.remove(param1);
         updateDialog(true);
      }
      
      public function playerJoined(param1:GameLobbyPlayerData) : void
      {
         if(param1)
         {
            _SafeStr_5806.add(param1.userId,param1);
            updateDialog(true,param1.figure);
         }
      }
      
      public function clearPlayerList() : void
      {
         _SafeStr_5806.reset();
      }
      
      public function startCountdown(param1:int) : void
      {
         disposeCountdownTimer();
         _SafeStr_5069 = param1;
         _SafeStr_5892 = new Timer(1000,param1);
         _SafeStr_5892.addEventListener("timer",onTick);
         _SafeStr_5892.start();
         updateDialog(false);
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         if(_SafeStr_5069 && _SafeStr_5069 > 0)
         {
            _SafeStr_5069 = _SafeStr_5069 - 1;
            HabboGamesCom.log("on tick " + _SafeStr_5069);
            updateDialog(false);
         }
      }
      
      public function stopCountdown() : void
      {
         disposeCountdownTimer();
         updateDialog(false);
      }
      
      public function set queuePosition(param1:int) : void
      {
         _SafeStr_6075 = param1;
      }
      
      private function updateDialog(param1:Boolean, param2:String = null) : void
      {
         var _loc16_:String = null;
         var _loc13_:String = null;
         var _loc9_:IRegionWindow = null;
         var _loc8_:_SafeCls_2133 = null;
         var _loc15_:SnowWarAnimatedWindowElement = null;
         var _loc10_:_SafeCls_1793 = null;
         var _loc4_:BitmapData = null;
         var _loc6_:Point = null;
         var _loc14_:_SafeCls_1728 = _SafeStr_4929.findChildByName("wait_text") as ITextWindow;
         var _loc5_:_SafeCls_1728 = _SafeStr_4929.findChildByName("wait_text_stroke") as ITextWindow;
         var _loc3_:_SafeCls_85 = _SafeStr_4581.localization;
         if(_SafeStr_5069 >= 0)
         {
            _loc16_ = "snowwar.lobby_game_start_countdown";
            _loc3_.registerParameter(_loc16_,"seconds",String(_SafeStr_5069));
            _loc13_ = _loc16_ + " " + "%seconds%" + " " + _SafeStr_5069;
         }
         else if(_SafeStr_6075 >= 0)
         {
            _loc16_ = "snowwar.lobby_arena_queue_position";
            _loc3_.registerParameter(_loc16_,"position",String(_SafeStr_6075));
            _loc13_ = _loc16_ + " " + "%position%" + " " + _SafeStr_6075;
         }
         else
         {
            _loc13_ = _loc16_ = "snowwar.lobby_waiting_for_more_players";
         }
         var _loc11_:String = _loc3_.getLocalization(_loc16_);
         if(_loc11_)
         {
            _loc14_.caption = _loc11_;
            _loc5_.caption = _loc11_;
         }
         else
         {
            _loc14_.caption = _loc13_;
            _loc5_.caption = _loc13_;
         }
         var _loc7_:int = 0;
         var _loc12_:IItemGridWindow = _SafeStr_4929.findChildByName("players_grid") as IItemGridWindow;
         if(param1)
         {
            for each(var _loc17_ in _SafeStr_5806.getValues())
            {
               _loc10_ = null;
               if(_loc17_.figure == param2 || !param2)
               {
                  _loc10_ = _SafeStr_4581.avatarManager.createAvatarImage(_loc17_.figure,"h",_loc17_.gender,this);
               }
               if(_loc10_)
               {
                  _loc10_.setDirection("head",2);
                  _loc4_ = _loc10_.getCroppedImage("head");
                  _loc9_ = _loc12_.getGridItemAt(_loc7_) as IRegionWindow;
                  if(_loc9_)
                  {
                     _loc9_.toolTipCaption = _loc17_.name;
                     _loc9_.mouseThreshold = 0;
                     _loc8_ = _loc9_.findChildByName("image") as _SafeCls_2133;
                     _loc15_ = _SafeStr_5411.remove(_loc8_);
                     if(_loc15_)
                     {
                        _loc15_.dispose();
                     }
                     if(_loc8_.bitmap)
                     {
                        _loc8_.bitmap.dispose();
                     }
                     _loc8_.bitmap = new BitmapData(_loc8_.width,_loc8_.height,true,0);
                     _loc6_ = new Point((_loc8_.width - _loc4_.width) / 2,(_loc8_.height - _loc4_.height) / 2);
                     _loc8_.bitmap.copyPixels(_loc4_,_loc4_.rect,_loc6_);
                  }
                  _loc4_.dispose();
                  _loc10_.dispose();
               }
               _loc7_++;
            }
            while(_loc7_ < maxNumberOfPlayers)
            {
               _loc9_ = _loc12_.getGridItemAt(_loc7_) as IRegionWindow;
               _loc8_ = _loc9_.findChildByName("image") as _SafeCls_2133;
               if(!_SafeStr_5411.hasKey(_loc8_))
               {
                  _loc15_ = new SnowWarAnimatedWindowElement(_SafeStr_4581.assets,_loc8_,"load_",8);
                  _SafeStr_5411.add(_loc8_,_loc15_);
               }
               _loc7_++;
            }
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         updateDialog(true,param1);
      }
      
      public function get levelName() : String
      {
         return _levelName;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      public function get numberOfPlayers() : int
      {
         return _numberOfPlayers;
      }
      
      public function get maxNumberOfPlayers() : int
      {
         return _maxNumberOfPlayers;
      }
      
      public function set levelName(param1:String) : void
      {
         _levelName = param1;
      }
      
      public function set maxNumberOfPlayers(param1:int) : void
      {
         _maxNumberOfPlayers = param1;
      }
      
      public function set numberOfTeams(param1:int) : void
      {
         _numberOfTeams = param1;
      }
      
      public function set numberOfPlayers(param1:int) : void
      {
         _numberOfPlayers = param1;
      }
      
      public function set counter(param1:int) : void
      {
         _SafeStr_5069 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3649 = "_-VI"
 * @identifier _SafePkg_2093 = "_-gv"
 * @identifier _SafeStr_4581 = "_-S1W"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_5069 = "_-bp"
 * @identifier _SafeStr_5411 = "_-jj"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_5806 = "_-I2H"
 * @identifier _SafeStr_5892 = "_-h1V"
 * @identifier _SafeStr_6075 = "_-n1Q"
 */
