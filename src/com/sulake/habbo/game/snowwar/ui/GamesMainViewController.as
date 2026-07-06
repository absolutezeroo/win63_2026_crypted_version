package com.sulake.habbo.game.snowwar.ui
{
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.SnowWarAnimatedWindowElement;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GamesMainViewController implements _SafeCls_47
   {
      
      private static const INSTRUCTION_FRAME_LENGTH:int = 1000;
      
      private static const INSTRUCTION_ASSETS:Array = ["move_","throw_1_","throw_2_","throw_3_","balls_"];
      
      private static const INSTRUCTION_FRAME_COUNTS:Array = [4,4,5,5,5];
      
      private var _SafeStr_4581:SnowWarEngine;
      
      private var _SafeStr_5051:_SafeCls_1828;
      
      private var _SafeStr_4565:_SafeCls_1828;
      
      private var _SafeStr_4817:GameLobbyWindowCtrl;
      
      private var _SafeStr_5769:Boolean;
      
      private var _SafeStr_5725:SnowWarAnimatedWindowElement;
      
      private var _SafeStr_5741:Timer;
      
      private var _SafeStr_5009:int = 0;
      
      private var _SafeStr_4891:int = 0;
      
      public function GamesMainViewController(param1:SnowWarEngine)
      {
         super();
         _SafeStr_4581 = param1;
      }
      
      public function get gameEngine() : SnowWarEngine
      {
         return _SafeStr_4581;
      }
      
      public function get rootWindow() : _SafeCls_1828
      {
         return _SafeStr_5051;
      }
      
      public function get lobbyView() : GameLobbyWindowCtrl
      {
         return _SafeStr_4817;
      }
      
      public function toggleVisibility() : void
      {
         if(_SafeStr_5051)
         {
            _SafeStr_5051.visible = !rootWindow.visible;
         }
         else
         {
            openMainWindow(true);
         }
      }
      
      private function createWindow() : void
      {
         var _loc1_:int = 0;
         _SafeStr_5051 = WindowUtils.createWindow("games_main",1) as _SafeCls_1828;
         _SafeStr_5051.findChildByTag("close").addEventListener("WME_CLICK",onClose);
         _SafeStr_5051.visible = true;
         _SafeStr_5051.center();
         _SafeStr_4565 = _SafeStr_5051.findChildByName("quick_play_container") as _SafeCls_1828;
         _SafeStr_4565.findChildByName("play.button").addEventListener("WME_CLICK",onPlay);
         _SafeStr_4565.visible = false;
         _SafeStr_4565.findChildByName("instructions_link").addEventListener("WME_CLICK",onInstructions);
         _SafeStr_4565.findChildByName("leaderboard_link").addEventListener("WME_CLICK",onLeaderboard);
         _SafeStr_4565.findChildByName("instructions_back").addEventListener("WME_CLICK",onBack);
         _SafeStr_4565.findChildByName("instructions_next").addEventListener("WME_CLICK",onNext);
         _SafeStr_4565.findChildByName("instructions_prev").addEventListener("WME_CLICK",onPrevious);
         _SafeStr_4565.findChildByName("games_vip_region").addEventListener("WME_CLICK",onOpenClubCenter);
         _SafeStr_4565.procedure = windowEventProc;
         _SafeStr_4565.findChildByName("leaderboard_link").visible = _SafeStr_4581.config.getBoolean("games.highscores.enabled");
         var _loc2_:IItemListWindow = _SafeStr_4565.findChildByName("page_list") as IItemListWindow;
         _loc1_ = 0;
         while(_loc1_ < _loc2_.numListItems)
         {
            _loc2_.getListItemAt(_loc1_).addEventListener("WME_CLICK",onSelectPage);
            _loc1_++;
         }
         _SafeStr_5769 = false;
         updateGameStartingStatus();
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_OVER" || param1.type == "WME_OUT")
         {
            switch(param2.name)
            {
               case "btn_more_games_10":
                  WindowUtils.setElementImage(param2,getBitmap("btn_more_games_10" + (param1.type == "WME_OVER" ? "_hi" : "")));
                  break;
               case "btn_more_games_100":
                  WindowUtils.setElementImage(param2,getBitmap("btn_more_games_100" + (param1.type == "WME_OVER" ? "_hi" : "")));
                  break;
               case "btn_more_games_300":
                  WindowUtils.setElementImage(param2,getBitmap("btn_more_games_300" + (param1.type == "WME_OVER" ? "_hi" : "")));
            }
         }
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "btn_more_games_10":
                  _SafeStr_4581.catalog.buySnowWarTokensOffer("GET_SNOWWAR_TOKENS");
                  _SafeStr_4581.logGameEvent("gameFramework.buyTokens.clicked.frontView");
                  break;
               case "btn_more_games_100":
                  _SafeStr_4581.catalog.buySnowWarTokensOffer("GET_SNOWWAR_TOKENS2");
                  _SafeStr_4581.logGameEvent("gameFramework.buyTokens.clicked.frontView");
                  break;
               case "btn_more_games_300":
                  _SafeStr_4581.catalog.buySnowWarTokensOffer("GET_SNOWWAR_TOKENS3");
                  _SafeStr_4581.logGameEvent("gameFramework.buyTokens.clicked.frontView");
            }
         }
      }
      
      public function close(param1:Boolean) : void
      {
         if(_SafeStr_4817 && _SafeStr_4817.visible)
         {
            _SafeStr_4817.onClose(param1);
         }
         disposeViews();
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         close(true);
      }
      
      private function onPlay(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4581.freeGamesLeft != 0)
         {
            _SafeStr_4581.startQuickServerGame();
         }
         else
         {
            _SafeStr_4581.openGetMoreGames("gameFramework.onPlay.clicked.frontView");
         }
      }
      
      private function updateGettingMoreGamesOption() : void
      {
         var _loc1_:_SafeCls_1728 = _SafeStr_4565.findChildByName("play.button");
         if(_SafeStr_4581.freeGamesLeft == 0)
         {
            _loc1_.visible = false;
         }
         else
         {
            _loc1_.visible = true;
         }
      }
      
      private function onInstructions(param1:WindowMouseEvent) : void
      {
         showInstructions(true);
      }
      
      private function onLeaderboard(param1:WindowMouseEvent) : void
      {
         _SafeStr_4581.showLeaderboard();
      }
      
      private function onBack(param1:WindowMouseEvent) : void
      {
         showInstructions(false);
      }
      
      private function onNext(param1:WindowMouseEvent) : void
      {
         _SafeStr_4891 = _SafeStr_4891 + 1;
         _SafeStr_4891 %= INSTRUCTION_ASSETS.length;
         showInstructions(true);
      }
      
      private function onPrevious(param1:WindowMouseEvent) : void
      {
         _SafeStr_4891 = _SafeStr_4891 - 1 + INSTRUCTION_ASSETS.length;
         _SafeStr_4891 %= INSTRUCTION_ASSETS.length;
         showInstructions(true);
      }
      
      private function onSelectPage(param1:WindowMouseEvent) : void
      {
         _SafeStr_4891 = parseInt(param1.window.name.replace("page_",""));
         showInstructions(true);
      }
      
      private function showInstructions(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc7_:_SafeCls_1828 = null;
         _SafeStr_4565.findChildByName("teaser_container").visible = !param1;
         _SafeStr_4565.findChildByName("instructions_container").visible = param1;
         if(_SafeStr_5725)
         {
            _SafeStr_5725.dispose();
            _SafeStr_5725 = null;
         }
         if(!param1)
         {
            return;
         }
         var _loc4_:_SafeCls_2133 = _SafeStr_4565.findChildByName("instructions_image") as _SafeCls_2133;
         var _loc6_:String = INSTRUCTION_ASSETS[_SafeStr_4891];
         var _loc2_:int = int(INSTRUCTION_FRAME_COUNTS[_SafeStr_4891]);
         _SafeStr_5725 = new SnowWarAnimatedWindowElement(_SafeStr_4581.assets,_loc4_,_loc6_,_loc2_,1000);
         _SafeStr_4565.findChildByName("instruction_text").caption = "${snowwar.instructions." + (_SafeStr_4891 + 1) + "}";
         var _loc5_:IItemListWindow = _SafeStr_4565.findChildByName("page_list") as IItemListWindow;
         _loc3_ = 0;
         while(_loc3_ < _loc5_.numListItems)
         {
            _loc7_ = _loc5_.getListItemAt(_loc3_) as _SafeCls_1828;
            _loc6_ = _loc3_ <= _SafeStr_4891 ? "pagination_ball_hilite" : "pagination_ball";
            WindowUtils.setElementImage(_loc7_.getChildAt(0),getBitmap(_loc6_));
            _loc3_++;
         }
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         var _loc2_:_SafeCls_1742 = _SafeStr_4581.assets.getAssetByName(param1);
         if(_loc2_)
         {
            return _loc2_.content as BitmapData;
         }
         return null;
      }
      
      private function onOpenClubCenter(param1:WindowMouseEvent) : void
      {
         _SafeStr_4581.openClubCenter("gameFramework.getVip.clicked.frontView");
      }
      
      public function openMainWindow(param1:Boolean) : void
      {
         if(!_SafeStr_5051 && param1)
         {
            createWindow();
         }
         else if(!rootWindow && !param1)
         {
            return;
         }
         if(_SafeStr_4817)
         {
            _SafeStr_4817.visible = false;
         }
         _SafeStr_4565.visible = true;
      }
      
      public function openGameLobbyWindow(param1:String, param2:int, param3:int) : void
      {
         if(!_SafeStr_5051)
         {
            createWindow();
         }
         if(!_SafeStr_4817)
         {
            _SafeStr_4817 = new GameLobbyWindowCtrl(this,param1,param2,param3);
         }
         else
         {
            _SafeStr_4817.levelName = param1;
            _SafeStr_4817.numberOfTeams = param2;
            _SafeStr_4817.maxNumberOfPlayers = param3;
            _SafeStr_4817.clearPlayerList();
         }
         _SafeStr_4565.visible = false;
         _SafeStr_4817.visible = true;
      }
      
      public function dispose() : void
      {
         if(!_SafeStr_5769)
         {
            disposeViews();
            _SafeStr_5769 = true;
            disposeCounter();
         }
      }
      
      private function disposeViews() : void
      {
         if(_SafeStr_5725)
         {
            _SafeStr_5725.dispose();
            _SafeStr_5725 = null;
         }
         if(_SafeStr_4817)
         {
            _SafeStr_4817.dispose();
            _SafeStr_4817 = null;
         }
         if(_SafeStr_4565)
         {
            _SafeStr_4565.dispose();
            _SafeStr_4565 = null;
         }
         if(_SafeStr_5051)
         {
            _SafeStr_5051.dispose();
            _SafeStr_5051 = null;
         }
      }
      
      private function disposeCounter() : void
      {
         if(_SafeStr_5741)
         {
            _SafeStr_5741.removeEventListener("timer",onTick);
            _SafeStr_5741.stop();
            _SafeStr_5741 = null;
         }
         _SafeStr_5009 = NaN;
      }
      
      public function get gameLobbyWindowActive() : Boolean
      {
         return _SafeStr_4817 && _SafeStr_4817.visible;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function updateGameStartingStatus() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         var _loc3_:ITextWindow = null;
         var _loc2_:_SafeCls_1728 = null;
         if(_SafeStr_4565 && _SafeStr_4565.visible)
         {
            WindowUtils.setCaption(_SafeStr_4565.findChildByName("games_left"),_SafeStr_4581.freeGamesLeft.toString());
            _loc1_ = _SafeStr_4565.findChildByName("games_left_region") as _SafeCls_1828;
            _loc3_ = _SafeStr_4565.findChildByName("games_left_stroke") as ITextWindow;
            _loc2_ = _SafeStr_4565.findChildByName("play.button");
            _loc2_.visible = true;
            updateGettingMoreGamesOption();
            if(checkGameAmountStatus(_loc1_,_loc3_,_loc2_))
            {
               checkBlockStatus(_loc2_);
            }
         }
      }
      
      private function checkGameAmountStatus(param1:_SafeCls_1828, param2:ITextWindow, param3:_SafeCls_1728) : Boolean
      {
         if(_SafeStr_4581.hasUnlimitedGames)
         {
            param1.visible = false;
            return true;
         }
         param1.visible = true;
         var _loc4_:_SafeCls_1728 = ITextWindow(_SafeStr_4565.findChildByName("play_text"));
         param3.color = 5622784;
         switch(_SafeStr_4581.freeGamesLeft - -1)
         {
            case 0:
               param1.visible = false;
               WindowUtils.setCaption(_loc4_,"${snowwar.play}");
               return true;
            case 1:
               param1.visible = true;
               param2.textColor = 16711680;
               WindowUtils.setCaption(_loc4_,"${catalog.vip.buy.title}");
               return false;
            default:
               param1.visible = true;
               param2.textColor = 1079212;
               WindowUtils.setCaption(_loc4_,"${snowwar.play}");
               return true;
         }
      }
      
      private function checkBlockStatus(param1:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_1728 = ITextWindow(_SafeStr_4565.findChildByName("play_text"));
         if(_SafeStr_5009 > 0)
         {
            param1.disable();
            param1.color = 13421772;
            _loc3_ = Math.floor(_SafeStr_5009 / 60);
            _loc2_ = _SafeStr_5009 % 60;
            _loc4_.caption = _loc3_ + ":" + (_loc2_ < 10 ? "0" + _loc2_ : _loc2_);
         }
         else if(_SafeStr_5009 <= 0)
         {
            param1.enable();
            param1.color = 5622784;
            WindowUtils.setCaption(_loc4_,"${snowwar.play}");
         }
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(_SafeStr_5009 && _SafeStr_5009 > 0)
         {
            _SafeStr_5009 = _SafeStr_5009 - 1;
            HabboGamesCom.log("on block tick " + _SafeStr_5009);
            updateGameStartingStatus();
         }
         if(_SafeStr_5009 <= 0)
         {
            updateGameStartingStatus();
            disposeCounter();
         }
      }
      
      public function changeBlockStatus(param1:int) : void
      {
         if(param1 > 0)
         {
            _SafeStr_5009 = param1;
            if(!_SafeStr_5741)
            {
               _SafeStr_5741 = new Timer(1000,_SafeStr_5009);
               _SafeStr_5741.addEventListener("timer",onTick);
               _SafeStr_5741.start();
            }
         }
         updateGameStartingStatus();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4581 = "_-S1W"
 * @identifier _SafeStr_4817 = "_-5m"
 * @identifier _SafeStr_4891 = "_-sY"
 * @identifier _SafeStr_5009 = "_-TO"
 * @identifier _SafeStr_5051 = "_-g1h"
 * @identifier _SafeStr_5725 = "_-iL"
 * @identifier _SafeStr_5741 = "_-f1y"
 * @identifier _SafeStr_5769 = "_-P3"
 */
