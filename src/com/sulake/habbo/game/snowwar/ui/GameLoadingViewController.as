package com.sulake.habbo.game.snowwar.ui
{
   import _SafePkg_1804._SafeCls_2162;
   import _SafePkg_3158.Game2ExitGameMessageComposer;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.avatar._SafeCls_1987;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyPlayerData;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.SnowWarAnimatedWindowElement;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class GameLoadingViewController implements _SafeCls_47, _SafeCls_67
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4581:SnowWarEngine;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5411:_SafeCls_481;
      
      private var _SafeStr_7890:GameLobbyData;
      
      private var _SafeStr_6792:BackgroundViewController;
      
      private var _avatarFigures:Array = [];
      
      public function GameLoadingViewController(param1:SnowWarEngine)
      {
         super();
         _SafeStr_4581 = param1;
         _SafeStr_5411 = new _SafeCls_481();
         createMainWindow();
         _SafeStr_6792 = new BackgroundViewController(_SafeStr_4581);
         _SafeStr_6792.background.visible = true;
         _SafeStr_4581.windowManager.getDesktop(1).visible = false;
         _SafeStr_4581.roomUI.visible = false;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_4581.windowManager.getDesktop(1).visible = true;
         _SafeStr_4581 = null;
         if(_SafeStr_5411)
         {
            for each(var _loc1_ in _SafeStr_5411)
            {
               _loc1_.dispose();
            }
            _SafeStr_5411.dispose();
            _SafeStr_5411 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6792)
         {
            _SafeStr_6792.dispose();
            _SafeStr_6792 = null;
         }
         _disposed = true;
         _avatarFigures = [];
      }
      
      private function createMainWindow() : void
      {
         _window = WindowUtils.createWindow("snowwar_ending") as _SafeCls_1828;
         _window.x = (_window.desktop.width - _window.width) / 2;
         _window.y = _window.desktop.height > 685 ? 115 : 10;
         WindowUtils.setCaption(_window.findChildByName("endingInformation"),"${snowwar.loading.title}");
         WindowUtils.hideElement(_window,"buttonsContainer");
         WindowUtils.hideElement(_window,"mostKillsContainer");
         WindowUtils.hideElement(_window,"mostHitsContainer");
         WindowUtils.hideElement(_window,"team1Score");
         WindowUtils.hideElement(_window,"team2Score");
         WindowUtils.hideElement(_window,"statusContainer");
         _window.findChildByName("loadingContainer").visible = true;
         _window.findChildByName("leave_link_region").procedure = onCancel;
      }
      
      private function onCancel(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         onClose();
      }
      
      private function onClose() : void
      {
         if(_SafeStr_4581 != null)
         {
            _SafeStr_4581.gameCancelled(true);
            _SafeStr_4581.send(new Game2ExitGameMessageComposer());
            if(_SafeStr_4581.roomBeforeGame > -1)
            {
               _SafeStr_4581.send(new _SafeCls_2162(_SafeStr_4581.roomBeforeGame,false,true));
            }
            _SafeStr_4581.disposeLoadingView();
         }
      }
      
      public function show(param1:GameLobbyData) : void
      {
         _SafeStr_7890 = param1;
         var _loc2_:_SafeCls_2133 = _window.findChildByName("arenaPreview") as _SafeCls_2133;
         var _loc3_:_SafeCls_1742 = _SafeStr_4581.assets.getAssetByName("arena_" + param1.fieldType + "_preview");
         if(_loc3_)
         {
            _loc2_.bitmap = _loc3_.content as BitmapData;
            _loc2_.disposesBitmap = false;
         }
         WindowUtils.setCaption(_window.findChildByName("arenaName"),_SafeStr_4581.getArenaName(param1));
         renderPlayers();
      }
      
      private function renderPlayers() : void
      {
         clearPlayers();
         for each(var _loc1_ in _SafeStr_7890.players.sort(GameLobbyPlayerData._SafeStr_8784))
         {
            addPlayer(_loc1_);
         }
      }
      
      private function clearPlayers() : void
      {
         var _loc2_:IItemListWindow = null;
         var _loc1_:int = 1;
         while(true)
         {
            _loc2_ = _window.findChildByName("team" + _loc1_++ + "PlayersList") as IItemListWindow;
            if(_loc2_ == null)
            {
               break;
            }
            _loc2_.destroyListItems();
         }
      }
      
      private function addPlayer(param1:GameLobbyPlayerData) : void
      {
         var _loc12_:int = 0;
         var _loc5_:int = param1.teamId;
         var _loc8_:IItemListWindow = _window.findChildByName("team" + _loc5_ + "PlayersList") as IItemListWindow;
         var _loc7_:IItemListWindow = WindowUtils.createWindow("snowwar_results_player_team_" + _loc5_) as IItemListWindow;
         var _loc9_:_SafeCls_1828 = _loc7_.getListItemByName("playerImageContainer") as _SafeCls_1828;
         var _loc6_:_SafeCls_1828 = _loc7_.getListItemByName("playerDataContainer") as _SafeCls_1828;
         var _loc2_:_SafeCls_1828 = _loc7_.getListItemByName("playerScoreContainer") as _SafeCls_1828;
         if(param1.userId == _SafeStr_4581.sessionDataManager.userId)
         {
            WindowUtils.setElementImage(_loc9_.findChildByName("playerImageBackground"),getBitmap("green_square"));
         }
         switch(_loc5_ - 1)
         {
            case 1:
               _loc12_ = 4;
               break;
            default:
               _loc12_ = 2;
         }
         WindowUtils.setElementImage(getElement(_loc9_,"playerImage"),getAvatarFigure(param1.teamId,param1.figure,param1.gender,_loc12_));
         WindowUtils.setCaption(getElement(_loc6_,"playerName"),param1.name);
         WindowUtils.hideElement(_loc6_,"playerStats");
         WindowUtils.hideElement(_loc2_,"playerScore");
         WindowUtils.hideElement(_loc6_,"playerTotalStats");
         var _loc10_:_SafeCls_2133 = _loc6_.findChildByName("skillLevel") as _SafeCls_2133;
         if(_loc10_.bitmap)
         {
            _loc10_.bitmap.dispose();
         }
         _loc10_.bitmap = getSkillLevelImage(param1.skillLevel,param1.teamId);
         var _loc3_:IRegionWindow = _loc6_.findChildByName("scoreTooltip") as IRegionWindow;
         _loc3_.toolTipCaption = param1.totalScore.toString() + "/" + param1.scoreToNextLevel.toString();
         _loc3_.visible = true;
         _loc8_.addListItem(_loc7_);
         var _loc4_:_SafeCls_2133 = _loc2_.findChildByName("loadingIcon") as _SafeCls_2133;
         var _loc11_:SnowWarAnimatedWindowElement = _SafeStr_5411.remove(param1.userId);
         if(_loc11_)
         {
            _loc11_.dispose();
         }
         _loc11_ = new SnowWarAnimatedWindowElement(_SafeStr_4581.assets,_loc4_,"load_",8);
         _SafeStr_5411.add(param1.userId,_loc11_);
         _loc4_.visible = true;
      }
      
      private function getSkillLevelImage(param1:int, param2:int) : BitmapData
      {
         var _loc6_:BitmapData = null;
         var _loc8_:int = 0;
         var _loc7_:Point = null;
         param1 = Math.min(param1,30);
         var _loc3_:BitmapData = _SafeStr_4581.assets.getAssetByName("star_empty").content as BitmapData;
         var _loc11_:BitmapData = _SafeStr_4581.assets.getAssetByName("star_filled_bronze").content as BitmapData;
         var _loc9_:BitmapData = _SafeStr_4581.assets.getAssetByName("star_filled_silver").content as BitmapData;
         var _loc10_:BitmapData = _SafeStr_4581.assets.getAssetByName("star_filled_gold").content as BitmapData;
         var _loc5_:int = param1 > 0 ? (param1 - 1) % 10 + 1 : 0;
         var _loc4_:BitmapData = new BitmapData(150,13,true,0);
         _loc8_ = 0;
         while(_loc8_ < 10)
         {
            _loc7_ = param2 == 1 ? new Point(_loc8_ * 15,0) : new Point((9 - _loc8_) * 15,0);
            _loc6_ = param1 > 20 ? (_loc5_-- > 0 ? _loc10_ : _loc3_) : (param1 > 10 ? (_loc5_-- > 0 ? _loc9_ : _loc3_) : (_loc5_-- > 0 ? _loc11_ : _loc3_));
            _loc4_.copyPixels(_loc6_,_loc6_.rect,_loc7_);
            _loc8_++;
         }
         return _loc4_;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(_avatarFigures.indexOf(param1) == -1)
         {
            renderPlayers();
            _avatarFigures.push(param1);
         }
      }
      
      private function getElement(param1:_SafeCls_1828, param2:String) : _SafeCls_1728
      {
         return param1.findChildByName(param2);
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         return _SafeStr_4581.assets.getAssetByName(param1).content as BitmapData;
      }
      
      private function getAvatarFigure(param1:int, param2:String, param3:String, param4:int) : BitmapData
      {
         var _loc5_:_SafeCls_1987 = _SafeStr_4581.avatarManager.createFigureContainer(param2);
         switch(param1 - 1)
         {
            case 0:
               _loc5_.updatePart("ch",20000,[1]);
               break;
            case 1:
               _loc5_.updatePart("ch",20001,[1]);
               break;
            default:
               _loc5_.updatePart("ch",20000,[1]);
         }
         _loc5_.removePart("cc");
         var _loc6_:_SafeCls_1793 = _SafeStr_4581.avatarManager.createAvatarImage(_loc5_.getFigureString(),"h_50",param3,this);
         if(_loc6_)
         {
            _loc6_.setDirection("full",param4);
            return _loc6_.getCroppedImage("full");
         }
         return null;
      }
      
      public function showReadyPlayers(param1:Array) : void
      {
         var _loc3_:SnowWarAnimatedWindowElement = null;
         for each(var _loc2_ in param1)
         {
            _loc3_ = _SafeStr_5411.remove(_loc2_);
            if(_loc3_)
            {
               _loc3_.dispose();
            }
         }
         if(_SafeStr_5411.length == 0)
         {
            _SafeStr_5411.add(-1,new SnowWarAnimatedWindowElement(_SafeStr_4581.assets,_window.findChildByName("mainLoadingIcon") as _SafeCls_2133,"load_",8));
            WindowUtils.setCaption(_window.findChildByName("loadingText"),"${snowwar.loading_arena}");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1987 = "_-OK"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2162 = "_-oR"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_3158 = "_-T1U"
 * @identifier _SafeStr_4581 = "_-S1W"
 * @identifier _SafeStr_5411 = "_-jj"
 * @identifier _SafeStr_6792 = "_-h1i"
 * @identifier _SafeStr_7890 = "_-J1U"
 * @identifier _SafeStr_8784 = "_-nC"
 */
