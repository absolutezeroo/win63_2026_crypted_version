package com.sulake.habbo.game.snowwar.ui
{
   import _SafePkg_3158.Game2ExitGameMessageComposer;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.SnowWarAnimatedWindowElement;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class SnowWarUI implements _SafeCls_47, _SafeCls_67
   {
      
      private static const EMPTY_AMMO_FLASH_FRAMES:int = 4;
      
      private static const EMPTY_AMMO_FRAME_LENGTH:int = 75;
      
      private static const SCORE_FLASH_FRAMES:int = 4;
      
      private static const SCORE_FRAME_LENGTH:int = 50;
      
      private static const MAX_SNOWBALLS:int = 5;
      
      private static const MAX_ENERGY:int = 5;
      
      private var _SafeStr_4581:SnowWarEngine;
      
      private var _exit:_SafeCls_1828;
      
      private var _snowballs:_SafeCls_1828;
      
      private var _SafeStr_5135:_SafeCls_1828;
      
      private var _SafeStr_4902:_SafeCls_1828;
      
      private var _teamScores:_SafeCls_1828;
      
      private var _SafeStr_5345:_SafeCls_1828;
      
      private var _checksumIndicatorColor:RGBColor;
      
      private var _tweenColor:RGBColor;
      
      private var _SafeStr_4809:_SafeCls_2133;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_6279:int = 1;
      
      private var _timeSinceLastUpdate:uint;
      
      private var _SafeStr_9460:int = -1;
      
      private var _SafeStr_8339:int = 5;
      
      private var _SafeStr_7707:_SafeCls_2133;
      
      private var _makingSnowballs:Boolean = false;
      
      private var _SafeStr_9879:int = 5;
      
      private var _SafeStr_6531:_SafeCls_2133;
      
      private var _SafeStr_5540:SnowWarAnimatedWindowElement;
      
      private var _emptyAmmoFlash:_SafeCls_2133;
      
      private var _emptyAmmoAnimation:SnowWarAnimatedWindowElement;
      
      private var _SafeStr_6839:_SafeCls_2133;
      
      private var _SafeStr_6036:int = 0;
      
      private var _SafeStr_9207:String = "";
      
      private var _SafeStr_5629:Timer;
      
      private var _SafeStr_7032:Boolean;
      
      public function SnowWarUI(param1:SnowWarEngine)
      {
         super();
         _SafeStr_4581 = param1;
         _SafeStr_4581.windowManager.getDesktop(1).visible = false;
         _SafeStr_7032 = _SafeStr_4581.sessionDataManager.hasSecurity(4);
         if(_SafeStr_7032)
         {
            _checksumIndicatorColor = new RGBColor();
            _tweenColor = new RGBColor(16777215);
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_4581.windowManager.getDesktop(1).visible = true;
         _SafeStr_4581 = null;
         if(_exit)
         {
            _exit.dispose();
            _exit = null;
         }
         if(_snowballs)
         {
            _SafeStr_7707 = null;
            _SafeStr_6531 = null;
            _emptyAmmoFlash = null;
            _snowballs.dispose();
            _snowballs = null;
         }
         if(_SafeStr_5135)
         {
            _SafeStr_6839 = null;
            _SafeStr_5135.dispose();
            _SafeStr_5135 = null;
         }
         if(_SafeStr_4902)
         {
            _SafeStr_4902.dispose();
            _SafeStr_4902 = null;
         }
         if(_teamScores)
         {
            _teamScores.dispose();
            _teamScores = null;
         }
         if(_SafeStr_4809)
         {
            _SafeStr_4809.dispose();
            _SafeStr_4809 = null;
         }
         if(_emptyAmmoAnimation != null)
         {
            _emptyAmmoAnimation.dispose();
            _emptyAmmoAnimation = null;
         }
         if(_SafeStr_5345)
         {
            _SafeStr_5345.dispose();
            _SafeStr_5345 = null;
         }
         if(_SafeStr_5629)
         {
            _SafeStr_5629.removeEventListener("timerComplete",onTimerHider);
            _SafeStr_5629.stop();
            _SafeStr_5629 = null;
         }
         disposeLoadIcon();
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function init() : void
      {
         _exit = WindowUtils.createWindow("snowwar_exit") as _SafeCls_1828;
         _exit.addEventListener("WME_CLICK",onExit);
         _exit.x = 0;
         _exit.y = 10;
         _snowballs = WindowUtils.createWindow("snowwar_snowballs") as _SafeCls_1828;
         var _loc1_:_SafeCls_1728 = _snowballs.findChildByName("make_snowball");
         _loc1_.addEventListener("WME_DOWN",onMakeSnowballDown);
         _loc1_.addEventListener("WME_UP",onMakeSnowballUp);
         _loc1_.addEventListener("WME_OUT",onMakeSnowballUp);
         _snowballs.center();
         _snowballs.x = 10;
         _SafeStr_7707 = _snowballs.findChildByName("makeSnowballImage") as _SafeCls_2133;
         _emptyAmmoFlash = _snowballs.findChildByName("emptyFlashImage") as _SafeCls_2133;
         _emptyAmmoFlash.visible = false;
         _emptyAmmoAnimation = new SnowWarAnimatedWindowElement(_SafeStr_4581.assets,_emptyAmmoFlash,"ui_no_balls_",4,75,true);
         _SafeStr_6531 = _snowballs.findChildByName("ballProgress") as _SafeCls_2133;
         _SafeStr_5135 = WindowUtils.createWindow("snowwar_own_stats") as _SafeCls_1828;
         _SafeStr_5135.x = 10;
         _SafeStr_5135.y = _SafeStr_5135.desktop.height - _SafeStr_5135.height - 10;
         _SafeStr_6839 = _SafeStr_5135.findChildByName("backgroundFlashImage") as _SafeCls_2133;
         updateUserImage();
         _teamScores = WindowUtils.createWindow("snowwar_team_scores") as _SafeCls_1828;
         _teamScores.x = _teamScores.desktop.width - _teamScores.width - 10;
         _teamScores.y = 10;
         _SafeStr_4902 = WindowUtils.createWindow("snowwar_timer") as _SafeCls_1828;
         _SafeStr_4902.x = _SafeStr_4902.desktop.width - _SafeStr_4902.width - 50;
         _SafeStr_4902.y = 105;
         timer = 0;
         _SafeStr_4809 = WindowUtils.createWindow("counter") as _SafeCls_2133;
         _SafeStr_4809.center();
         if(_SafeStr_7032)
         {
            _SafeStr_4902.getChildByName("checksumIndicator").visible = true;
            _checksumIndicatorColor.fromInt(_SafeStr_4902.color);
         }
         _SafeStr_8339 = 5;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         updateUserImage();
      }
      
      private function updateUserImage() : void
      {
         var _loc1_:BitmapData = null;
         var _loc3_:String = _SafeStr_4581.sessionDataManager.figure;
         var _loc2_:String = _SafeStr_4581.sessionDataManager.gender;
         var _loc4_:_SafeCls_1793 = _SafeStr_4581.avatarManager.createAvatarImage(_loc3_,"h",_loc2_,this);
         if(_loc4_ != null)
         {
            _loc4_.setDirection("full",2);
            _loc1_ = _loc4_.getCroppedImage("head");
            _loc4_.dispose();
            WindowUtils.setElementImage(_SafeStr_5135.findChildByName("user_image"),_loc1_);
            _loc1_.dispose();
         }
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         return _SafeStr_4581.assets.getAssetByName(param1).content as BitmapData;
      }
      
      private function getElement(param1:_SafeCls_1828, param2:String) : _SafeCls_1728
      {
         return param1.findChildByName(param2);
      }
      
      private function onMakeSnowballDown(param1:WindowMouseEvent) : void
      {
         makeSnowballButtonPressed(true);
         if(_SafeStr_4581.makeSnowball())
         {
            startWaitingForSnowball();
         }
      }
      
      private function onMakeSnowballUp(param1:WindowMouseEvent) : void
      {
         makeSnowballButtonPressed(false);
      }
      
      public function startWaitingForSnowball() : void
      {
         if(_SafeStr_5540 != null)
         {
            _SafeStr_5540.dispose();
            _SafeStr_5540 = null;
         }
         _SafeStr_5540 = new SnowWarAnimatedWindowElement(_SafeStr_4581.assets,_SafeStr_6531,"load_",8);
         SnowWarEngine.playSound("HBSTG_snowwar_make_snowball");
      }
      
      public function stopWaitingForSnowball() : void
      {
         disposeLoadIcon();
         SnowWarEngine.stopSound("HBSTG_snowwar_make_snowball");
         if(_makingSnowballs)
         {
            onMakeSnowballDown(null);
         }
      }
      
      private function disposeLoadIcon() : void
      {
         if(_SafeStr_5540 != null)
         {
            _SafeStr_5540.dispose();
            _SafeStr_5540 = null;
         }
      }
      
      private function onExit(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_5345)
         {
            _SafeStr_5345 = WindowUtils.createWindow("snowwar_exit_confirmation") as _SafeCls_1828;
            _SafeStr_5345.findChildByName("yes").addEventListener("WME_CLICK",confirmationHandler);
            _SafeStr_5345.findChildByName("no").addEventListener("WME_CLICK",confirmationHandler);
            _SafeStr_5345.findChildByTag("close").addEventListener("WME_CLICK",confirmationHandler);
         }
         else
         {
            _SafeStr_5345.visible = true;
            _SafeStr_5345.activate();
         }
      }
      
      private function confirmationHandler(param1:WindowMouseEvent) : void
      {
         if(param1.window.name == "yes")
         {
            _SafeStr_4581.send(new Game2ExitGameMessageComposer());
            _SafeStr_4581.resetGameSession();
            _SafeStr_4581.resetRoomSession();
         }
         else
         {
            _SafeStr_5345.visible = false;
         }
      }
      
      public function set snowballs(param1:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _snowballs.findChildByName("ball_" + _loc3_).visible = _loc3_ < param1;
            _loc3_++;
         }
         _SafeStr_9879 = param1;
         var _loc2_:_SafeCls_1728 = _snowballs.findChildByName("ball_" + param1);
         if(_loc2_ != null)
         {
            _SafeStr_6531.x = _loc2_.x;
            _SafeStr_6531.y = _loc2_.y;
         }
      }
      
      public function set ownScore(param1:int) : void
      {
         WindowUtils.setCaption(_SafeStr_5135.findChildByName("personal_score"),param1.toString());
      }
      
      public function set timer(param1:int) : void
      {
         if(_SafeStr_7032)
         {
            if(_checksumIndicatorColor)
            {
               _checksumIndicatorColor.tweenTo(_tweenColor);
               _SafeStr_4902.getChildByName("checksumIndicator").color = _checksumIndicatorColor.rgb;
            }
         }
         if(_SafeStr_9460 == param1)
         {
            return;
         }
         _SafeStr_9460 = param1;
         var _loc2_:String = "" + int(param1 / 60);
         var _loc3_:String = "" + int(param1 % 60);
         if(int(_loc2_) < 10)
         {
            _loc2_ = "0" + _loc2_;
         }
         if(int(_loc3_) < 10)
         {
            _loc3_ = "0" + _loc3_;
         }
         WindowUtils.showElement(_SafeStr_4902,"time_left");
         WindowUtils.setCaption(_SafeStr_4902.findChildByName("time_left"),_loc2_ + ":" + _loc3_);
         if(param1 <= 5 && param1 > 0)
         {
            SnowWarEngine.playSound("HBST_call_for_help");
            if(!_SafeStr_5629)
            {
               _SafeStr_5629 = new Timer(500,1);
               _SafeStr_5629.addEventListener("timerComplete",onTimerHider);
            }
            _SafeStr_5629.reset();
            _SafeStr_5629.start();
         }
      }
      
      private function onTimerHider(param1:TimerEvent) : void
      {
         if(_SafeStr_4902)
         {
            WindowUtils.hideElement(_SafeStr_4902,"time_left");
         }
      }
      
      public function set hitPoints(param1:int) : void
      {
         if(_SafeStr_8339 != param1)
         {
            WindowUtils.setElementImage(getElement(_SafeStr_5135,"energy_bar"),getBitmap("ui_me_health_" + Math.min(5,param1)));
            _SafeStr_8339 = param1;
         }
      }
      
      public function showChecksumError(param1:uint) : void
      {
         if(_SafeStr_7032)
         {
            _SafeStr_4902.color = param1;
            if(_checksumIndicatorColor)
            {
               _checksumIndicatorColor.fromInt(param1);
            }
         }
      }
      
      public function initCounter() : void
      {
         _timeSinceLastUpdate = 0;
         _SafeStr_6279 = 1;
      }
      
      public function update(param1:uint) : void
      {
         updateAmmoDisplay();
         updateCounterImage(param1);
         updateScoreFlash(param1);
         updateTeamScores();
      }
      
      private function updateScoreFlash(param1:uint) : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_6036 > 0)
         {
            _loc2_ = _SafeStr_6036 / 50 + 1;
            if(_loc2_ > 4)
            {
               _SafeStr_6036 = 0;
               _SafeStr_6839.visible = false;
            }
            else
            {
               _SafeStr_6036 += param1;
               _SafeStr_6839.visible = true;
               WindowUtils.setElementImage(_SafeStr_6839,getBitmap(_SafeStr_9207 + _loc2_));
            }
         }
      }
      
      public function flashOwnScore(param1:Boolean) : void
      {
         _SafeStr_6036 = 1;
         _SafeStr_9207 = param1 ? "ui_me_plus_" : "ui_me_minus_";
      }
      
      private function updateAmmoDisplay() : void
      {
         _emptyAmmoFlash.visible = _SafeStr_9879 == 0 && _SafeStr_5540 == null;
      }
      
      private function updateCounterImage(param1:uint) : void
      {
         var _loc2_:BitmapData = null;
         var _loc3_:Point = null;
         var _loc5_:Boolean = false;
         _timeSinceLastUpdate += param1;
         if(_SafeStr_6279 < 6)
         {
            if(_timeSinceLastUpdate >= 1000)
            {
               _loc5_ = true;
               _timeSinceLastUpdate = 0;
            }
         }
         else if(_SafeStr_6279 < 11)
         {
            if(_timeSinceLastUpdate > 100)
            {
               _loc5_ = true;
               _timeSinceLastUpdate = 0;
            }
         }
         else if(_SafeStr_4809)
         {
            _SafeStr_4809.dispose();
            _SafeStr_4809 = null;
         }
         if(!_loc5_ || _SafeStr_5769 || !_SafeStr_4809)
         {
            return;
         }
         var _loc4_:BitmapDataAsset = _SafeStr_4581.assets.getAssetByName(padName("explosion",_SafeStr_6279)) as BitmapDataAsset;
         if(_loc4_)
         {
            _loc2_ = _loc4_.content as BitmapData;
            if(!_SafeStr_4809.bitmap)
            {
               _SafeStr_4809.bitmap = new BitmapData(_SafeStr_4809.width,_SafeStr_4809.height,true,16777215);
            }
            _SafeStr_4809.bitmap.fillRect(_SafeStr_4809.bitmap.rect,16777215);
            _loc3_ = new Point(-_loc4_.offset.x,-_loc4_.offset.y);
            _SafeStr_4809.bitmap.copyPixels(_loc2_,_loc2_.rect,_loc3_,null,null,true);
            _SafeStr_4809.invalidate();
         }
         _SafeStr_6279 = _SafeStr_6279 + 1;
      }
      
      private function padName(param1:String, param2:int, param3:int = 4) : String
      {
         var _loc4_:String = param2.toString();
         while(_loc4_.length < param3)
         {
            _loc4_ = "0" + _loc4_;
         }
         return param1 + _loc4_;
      }
      
      private function updateTeamScores() : void
      {
         var _loc1_:Array = _SafeStr_4581.gameArena.getTeamScores();
         if(_loc1_.length >= 2)
         {
            WindowUtils.setCaption(_teamScores.findChildByName("score_blue"),_loc1_[0]);
            WindowUtils.setCaption(_teamScores.findChildByName("score_red"),_loc1_[1]);
         }
      }
      
      private function makeSnowballButtonPressed(param1:Boolean) : void
      {
         if(_makingSnowballs != param1)
         {
            WindowUtils.setElementImage(_SafeStr_7707,getBitmap("ui_make_balls_" + (param1 ? "down" : "up")));
         }
         _makingSnowballs = param1;
      }
   }
}

class RGBColor
{
   
   private var _r:uint;
   
   private var _g:uint;
   
   private var _b:uint;
   
   private var _a:uint;
   
   public function RGBColor(param1:uint = 0)
   {
      super();
      fromInt(param1);
   }
   
   public function get r() : uint
   {
      return _r;
   }
   
   public function get g() : uint
   {
      return _g;
   }
   
   public function get b() : uint
   {
      return _b;
   }
   
   public function get a() : uint
   {
      return _a;
   }
   
   public function fromInt(param1:uint) : void
   {
      _a = param1 >> 24 & 0xFF;
      _r = param1 >> 16 & 0xFF;
      _g = param1 >> 8 & 0xFF;
      _b = param1 >> 0 & 0xFF;
   }
   
   public function get rgb() : uint
   {
      return _a << 24 | _r << 16 | _g << 8 | _b;
   }
   
   public function tweenTo(param1:RGBColor) : void
   {
      _a += (param1.a - a) / 24;
      _r += (param1.r - r) / 24;
      _g += (param1.g - g) / 24;
      _b += (param1.b - b) / 24;
   }
}

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafePkg_3158 = "_-T1U"
 * @identifier _SafeStr_4581 = "_-S1W"
 * @identifier _SafeStr_4809 = "_-B1"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5135 = "_-P27"
 * @identifier _SafeStr_5345 = "_-d1Y"
 * @identifier _SafeStr_5540 = "_-LJ"
 * @identifier _SafeStr_5629 = "_-X1k"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6036 = "_-M1E"
 * @identifier _SafeStr_6279 = "_-T1J"
 * @identifier _SafeStr_6531 = "_-d1f"
 * @identifier _SafeStr_6839 = "_-SL"
 * @identifier _SafeStr_7032 = "_-Lp"
 * @identifier _SafeStr_7707 = "_-ki"
 * @identifier _SafeStr_8339 = "_-B29"
 * @identifier _SafeStr_9207 = "_-zY"
 * @identifier _SafeStr_9460 = "_-817"
 * @identifier _SafeStr_9879 = "_-S1F"
 */
