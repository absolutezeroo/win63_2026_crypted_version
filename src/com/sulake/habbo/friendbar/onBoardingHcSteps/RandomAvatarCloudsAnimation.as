package com.sulake.habbo.friendbar.onBoardingHcSteps
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RandomAvatarCloudsAnimation extends Sprite
   {
      
      private static const cloud_1_1_png:Class = c1_1_png$a55850692dd444a64c3d3a4bb1b254911649153746;
      
      private static const cloud_1_2_png:Class = c1_2_png$6473ad95ca8dac006a578d348f1616ee1650352467;
      
      private static const cloud_1_3_png:Class = c1_3_png$4aa0fc6c006717a71a86adcaed6a0a141637906924;
      
      private static const cloud_1_4_png:Class = c1_4_png$c3662fb6c88f0d823dfde970324ad7101639075949;
      
      private static const cloud_2_1_png:Class = c2_1_png$3a1286940627a097555987ae6754c18e762727827;
      
      private static const cloud_2_2_png:Class = c2_2_png$d2ba0d642c06d93e31bfee2d70faf658762881068;
      
      private static const cloud_2_3_png:Class = c2_3_png$8f41f3687f992120e69b6c1f22d943a8759872685;
      
      private static const cloud_2_4_png:Class = c2_4_png$841b72e66576a1d3df4a1bad6dfe88ef761042734;
      
      private static const cloud_3_1_png:Class = _SafeCls_4510;
      
      private static const cloud_3_2_png:Class = _SafeCls_4511;
      
      private static const cloud_3_3_png:Class = _SafeCls_4512;
      
      private static const cloud_3_4_png:Class = _SafeCls_4513;
      
      private static const cloud_4_1_png:Class = _SafeCls_4514;
      
      private static const cloud_4_2_png:Class = _SafeCls_4515;
      
      private static const cloud_4_3_png:Class = _SafeCls_4516;
      
      private static const cloud_4_4_png:Class = _SafeCls_4517;
      
      private var _leftFrames:Array;
      
      private var _rightFrames:Array;
      
      private var _downFrames:Array;
      
      private var _altFrames:Array;
      
      private var _SafeStr_5747:Timer;
      
      private var _SafeStr_5230:int;
      
      private var _animationFrame:int;
      
      private var _SafeStr_5169:Sprite;
      
      private var _SafeStr_5018:Sprite;
      
      private var _SafeStr_5143:Sprite;
      
      private var _SafeStr_8574:Array = [-9,-8,-5,-3,3,5,8,9];
      
      private var _SafeStr_7718:int;
      
      public function RandomAvatarCloudsAnimation()
      {
         super();
         _rightFrames = [new cloud_1_1_png(),new cloud_1_2_png(),new cloud_1_3_png(),new cloud_1_4_png()];
         _leftFrames = [new cloud_2_1_png(),new cloud_2_2_png(),new cloud_2_3_png(),new cloud_2_4_png()];
         _downFrames = [new cloud_3_1_png(),new cloud_3_2_png(),new cloud_3_3_png(),new cloud_3_4_png()];
         _altFrames = [new cloud_4_1_png(),new cloud_4_2_png(),new cloud_4_3_png(),new cloud_4_4_png()];
         addEventListener("addedToStage",onAddedToStage);
      }
      
      private function dispose() : void
      {
         if(_SafeStr_5747)
         {
            _SafeStr_5747.reset();
            _SafeStr_5747 = null;
         }
         while(numChildren > 0)
         {
            removeChildAt(0);
         }
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         _SafeStr_5143 = new Sprite();
         addChild(_SafeStr_5143);
         _SafeStr_5169 = new Sprite();
         addChild(_SafeStr_5169);
         _SafeStr_5018 = new Sprite();
         addChild(_SafeStr_5018);
         resetAnimation();
      }
      
      private function resetAnimation() : void
      {
         _SafeStr_5230 = 0;
         _animationFrame = 0;
         _SafeStr_5143.addChild(_downFrames[0]);
         _SafeStr_5143.x = 75;
         _SafeStr_5143.y = 140;
         _SafeStr_5169.addChild(_leftFrames[0]);
         _SafeStr_5169.x = 30;
         _SafeStr_5169.y = 115;
         _SafeStr_5018.addChild(_rightFrames[0]);
         _SafeStr_5018.x = 85;
         _SafeStr_5018.y = 110;
         _SafeStr_5143.visible = true;
         _SafeStr_5169.visible = true;
         _SafeStr_5018.visible = true;
      }
      
      public function startAnimation() : void
      {
         resetAnimation();
         if(!_SafeStr_5747)
         {
            _SafeStr_5747 = new Timer(80);
            _SafeStr_5747.addEventListener("timer",onAnimateTimer);
         }
         var _loc1_:int = Math.round(Math.random() * (_SafeStr_8574.length - 1));
         _SafeStr_7718 = _SafeStr_8574[_loc1_];
         _SafeStr_5747.start();
      }
      
      private function onAnimateTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_5747 == null)
         {
            return;
         }
         _SafeStr_5230 = _SafeStr_5230 + 1;
         if(_SafeStr_5230 > 2 && _SafeStr_5230 < 5)
         {
            _animationFrame = 1;
         }
         else if(_SafeStr_5230 > 4 && _SafeStr_5230 < 7)
         {
            _animationFrame = 2;
         }
         else if(_SafeStr_5230 > 6 && _SafeStr_5230 < 9)
         {
            _animationFrame = 3;
         }
         else if(_SafeStr_5230 >= 9)
         {
            _SafeStr_5143.visible = false;
            _SafeStr_5169.visible = false;
            _SafeStr_5018.visible = false;
         }
         _SafeStr_5143.removeChildAt(0);
         _SafeStr_5169.removeChildAt(0);
         _SafeStr_5018.removeChildAt(0);
         _SafeStr_5143.addChild(_downFrames[_animationFrame]);
         _SafeStr_5169.addChild(_leftFrames[_animationFrame]);
         _SafeStr_5018.addChild(_rightFrames[_animationFrame]);
         var _loc2_:int = Math.round(Math.random() * 10);
         if(_loc2_ % 2 != 0)
         {
            _SafeStr_5018.removeChildAt(0);
            _SafeStr_5018.addChild(_altFrames[_animationFrame]);
         }
         else
         {
            _SafeStr_5143.removeChildAt(0);
            _SafeStr_5143.addChild(_altFrames[_animationFrame]);
         }
         if(_SafeStr_5230 <= 9)
         {
            _SafeStr_5018.x += 10 + Math.random() * 5;
            _SafeStr_5018.y -= _SafeStr_7718;
            _SafeStr_5169.x -= 10 + Math.random() * 5;
            _SafeStr_5169.y -= _SafeStr_7718;
            _SafeStr_5143.y += _SafeStr_7718 * 1.3;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4510 = "c3_1_png$b8a27d883b7b9ac026e1d262de97fb9f-670007188"
 * @identifier _SafeCls_4511 = "c3_2_png$fb5b793e86a5461ecc8bd2d4b2fd565b-664626963"
 * @identifier _SafeCls_4512 = "c3_3_png$d6810b469d9261bf8005d5fc662ffb27-663424146"
 * @identifier _SafeCls_4513 = "c3_4_png$c98b0029c7b87168551300a1866c3df6-666448913"
 * @identifier _SafeCls_4514 = "c4_1_png$4d589d01c301768cb372018e479d1fb0-2093299923"
 * @identifier _SafeCls_4515 = "c4_2_png$c31e870073b30435900e700d137f062a-2096308306"
 * @identifier _SafeCls_4516 = "c4_3_png$e85cebdd91df9f4580e3e06761934248-2095106513"
 * @identifier _SafeCls_4517 = "c4_4_png$52b87538ff3a48a02b7170d0e35fe322-2090791256"
 * @identifier _SafeStr_5018 = "_-l1p"
 * @identifier _SafeStr_5143 = "_-Z1W"
 * @identifier _SafeStr_5169 = "_-JR"
 * @identifier _SafeStr_5230 = "_-J2v"
 * @identifier _SafeStr_5747 = "_-B2Z"
 * @identifier _SafeStr_7718 = "_-A2j"
 * @identifier _SafeStr_8574 = "_-xB"
 */
