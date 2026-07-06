package com.sulake.habbo.game.snowwar
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.game.snowwar.utils.Direction8;
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   
   public class KeyboardControl implements _SafeCls_47
   {
      
      private static const NUMBER_0:uint = 48;
      
      private static const NUMBER_1:uint = 49;
      
      private static const NUMBER_2:uint = 50;
      
      private static const NUMBER_3:uint = 51;
      
      private static const NUMBER_4:uint = 52;
      
      private static const NUMBER_5:uint = 53;
      
      private static const NUMBER_6:uint = 54;
      
      private static const NUMBER_7:uint = 55;
      
      private static const NUMBER_8:uint = 56;
      
      private static const NUMBER_9:uint = 57;
      
      private static const A:uint = 65;
      
      private static const B:uint = 66;
      
      private static const _SafeStr_10582:uint = 67;
      
      private static const D:uint = 68;
      
      private static const E:uint = 69;
      
      private static const F:uint = 70;
      
      private static const _SafeStr_10722:uint = 71;
      
      private static const _SafeStr_10819:uint = 72;
      
      private static const I:uint = 73;
      
      private static const _SafeStr_11646:uint = 74;
      
      private static const _SafeStr_11097:uint = 75;
      
      private static const L:uint = 76;
      
      private static const M:uint = 77;
      
      private static const N:uint = 78;
      
      private static const _SafeStr_10947:uint = 79;
      
      private static const _SafeStr_10987:uint = 80;
      
      private static const _SafeStr_10873:uint = 81;
      
      private static const _SafeStr_10787:uint = 82;
      
      private static const S:uint = 83;
      
      private static const _SafeStr_11496:uint = 84;
      
      private static const U:uint = 85;
      
      private static const V:uint = 86;
      
      private static const W:uint = 87;
      
      private static const X:uint = 88;
      
      private static const _SafeStr_10652:uint = 89;
      
      private static const _SafeStr_11615:uint = 90;
      
      private static const _SafeStr_11130:uint = 186;
      
      private static const EQUAL:uint = 187;
      
      private static const COMMA:uint = 188;
      
      private static const MINUS:uint = 189;
      
      private static const PERIOD:uint = 190;
      
      private static const SLASH:uint = 191;
      
      private static const BACKQUOTE:uint = 192;
      
      private static const LEFTBRACKET:uint = 219;
      
      private static const BACKSLASH:uint = 220;
      
      private static const RIGHTBRACKET:uint = 221;
      
      private static const _SafeStr_11364:uint = 222;
      
      private static const ALTERNATE:uint = 18;
      
      private static const BACKSPACE:uint = 8;
      
      private static const CAPS_LOCK:uint = 20;
      
      private static const COMMAND:uint = 15;
      
      private static const CONTROL:uint = 17;
      
      private static const DELETE:uint = 46;
      
      private static const DOWN:uint = 40;
      
      private static const _SafeStr_11515:uint = 35;
      
      private static const ENTER:uint = 13;
      
      private static const ESCAPE:uint = 27;
      
      private static const F1:uint = 112;
      
      private static const F2:uint = 113;
      
      private static const F3:uint = 114;
      
      private static const F4:uint = 115;
      
      private static const F5:uint = 116;
      
      private static const F6:uint = 117;
      
      private static const F7:uint = 118;
      
      private static const F8:uint = 119;
      
      private static const F9:uint = 120;
      
      private static const F10:uint = 121;
      
      private static const F11:uint = 122;
      
      private static const F12:uint = 123;
      
      private static const F13:uint = 124;
      
      private static const F14:uint = 125;
      
      private static const F15:uint = 126;
      
      private static const HOME:uint = 36;
      
      private static const INSERT:uint = 45;
      
      private static const _SafeStr_10087:uint = 37;
      
      private static const NUMPAD:uint = 21;
      
      private static const NUMPAD_0:uint = 96;
      
      private static const NUMPAD_1:uint = 97;
      
      private static const NUMPAD_2:uint = 98;
      
      private static const NUMPAD_3:uint = 99;
      
      private static const NUMPAD_4:uint = 100;
      
      private static const NUMPAD_5:uint = 101;
      
      private static const NUMPAD_6:uint = 102;
      
      private static const NUMPAD_7:uint = 103;
      
      private static const NUMPAD_8:uint = 104;
      
      private static const NUMPAD_9:uint = 105;
      
      private static const NUMPAD_ADD:uint = 107;
      
      private static const NUMPAD_DECIMAL:uint = 110;
      
      private static const NUMPAD_DIVIDE:uint = 111;
      
      private static const NUMPAD_ENTER:uint = 108;
      
      private static const NUMPAD_MULTIPLY:uint = 106;
      
      private static const NUMPAD_SUBTRACT:uint = 109;
      
      private static const PAGE_DOWN:uint = 34;
      
      private static const PAGE_UP:uint = 33;
      
      private static const RIGHT:uint = 39;
      
      private static const SHIFT:uint = 16;
      
      private static const _SafeStr_11630:uint = 32;
      
      private static const TAB:uint = 9;
      
      private static const _SafeStr_10286:uint = 38;
      
      private var _SafeStr_4901:Stage;
      
      private var _SafeStr_5671:Array = [];
      
      private var _SafeStr_4615:Direction8;
      
      public function KeyboardControl(param1:Stage)
      {
         super();
         _SafeStr_4901 = param1;
         param1.addEventListener("keyDown",keyboardEventHandler);
         param1.addEventListener("keyUp",keyboardEventHandler);
      }
      
      public function dispose() : void
      {
         _SafeStr_4901.removeEventListener("keyDown",keyboardEventHandler);
         _SafeStr_4901.removeEventListener("keyUp",keyboardEventHandler);
         _SafeStr_4901 = null;
         _SafeStr_4615 = null;
         _SafeStr_5671 = [];
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      private function keyboardEventHandler(param1:KeyboardEvent) : void
      {
         var _loc2_:int = _SafeStr_5671.indexOf(param1.keyCode);
         switch(param1.type)
         {
            case "keyDown":
               if(_loc2_ == -1)
               {
                  _SafeStr_5671.push(param1.keyCode);
               }
               break;
            case "keyUp":
               if(_loc2_ > -1)
               {
                  _SafeStr_5671.splice(_loc2_,1);
               }
         }
         _SafeStr_4615 = null;
         if(_SafeStr_5671.length == 0)
         {
            return;
         }
         if(_SafeStr_5671.length >= 2)
         {
            if(isDown(38) && isDown(37))
            {
               _SafeStr_4615 = Direction8.W;
            }
            else if(isDown(38) && isDown(39))
            {
               _SafeStr_4615 = Direction8.N;
            }
            else if(isDown(40) && isDown(37))
            {
               _SafeStr_4615 = Direction8.S;
            }
            else if(isDown(40) && isDown(39))
            {
               _SafeStr_4615 = Direction8.E;
            }
         }
         else if(isDown(38))
         {
            _SafeStr_4615 = Direction8.NW;
         }
         else if(isDown(40))
         {
            _SafeStr_4615 = Direction8.SE;
         }
         else if(isDown(37))
         {
            _SafeStr_4615 = Direction8.SW;
         }
         else if(isDown(39))
         {
            _SafeStr_4615 = Direction8.NE;
         }
         else if(isDown(81))
         {
            _SafeStr_4615 = Direction8.W;
         }
         else if(isDown(87))
         {
            _SafeStr_4615 = Direction8.NW;
         }
         else if(isDown(69))
         {
            _SafeStr_4615 = Direction8.N;
         }
         else if(isDown(65))
         {
            _SafeStr_4615 = Direction8.SW;
         }
         else if(isDown(68))
         {
            _SafeStr_4615 = Direction8.NE;
         }
         else if(isDown(90))
         {
            _SafeStr_4615 = Direction8.S;
         }
         else if(isDown(88))
         {
            _SafeStr_4615 = Direction8.SE;
         }
         else if(isDown(67))
         {
            _SafeStr_4615 = Direction8.E;
         }
      }
      
      private function isDown(param1:int) : Boolean
      {
         return _SafeStr_5671.indexOf(param1) > -1;
      }
      
      public function get direction() : Direction8
      {
         return _SafeStr_4615;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4901 = "_-L1T"
 * @identifier _SafeStr_5671 = "_-X1n"
 * @identifier _SafeStr_10087 = "_-jc"
 * @identifier _SafeStr_10286 = "_-c1X"
 * @identifier _SafeStr_10582 = "_-dA"
 * @identifier _SafeStr_10652 = "_-uv"
 * @identifier _SafeStr_10722 = "_-v1g"
 * @identifier _SafeStr_10787 = "_-02a"
 * @identifier _SafeStr_10819 = "_-H1b"
 * @identifier _SafeStr_10873 = "_-A5"
 * @identifier _SafeStr_10947 = "_-X2B"
 * @identifier _SafeStr_10987 = "_-N2F"
 * @identifier _SafeStr_11097 = "_-BA"
 * @identifier _SafeStr_11130 = "_-L1l"
 * @identifier _SafeStr_11364 = "_-Nc"
 * @identifier _SafeStr_11496 = "_-4c"
 * @identifier _SafeStr_11515 = "_-E20"
 * @identifier _SafeStr_11615 = "_-QS"
 * @identifier _SafeStr_11630 = "_-B21"
 * @identifier _SafeStr_11646 = "_-u1"
 */
