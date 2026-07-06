package com.sulake.habbo.inventory.badges
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class Badge
   {
      
      public static var _SafeStr_7442:_SafeCls_1828;
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _SafeStr_5053:String;
      
      private var _SafeStr_8039:Boolean;
      
      private var _SafeStr_7496:Boolean;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5584:_SafeCls_1728;
      
      private var _isUnseen:Boolean;
      
      private var _name:String;
      
      private var _desc:String;
      
      private var _SafeStr_4570:BadgesModel;
      
      private var _SafeStr_4788:int;
      
      private var _SafeStr_7592:int;
      
      public function Badge(param1:BadgesModel, param2:String, param3:String, param4:String, param5:Boolean, param6:int, param7:int)
      {
         super();
         _SafeStr_4570 = param1;
         _SafeStr_5053 = param2;
         _name = param3;
         _desc = param4;
         _isUnseen = param5;
         _SafeStr_4788 = param6;
         _SafeStr_7592 = param7;
         this.isSelected = false;
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_5053;
      }
      
      public function get badgeName() : String
      {
         return _name;
      }
      
      public function get badgeDescription() : String
      {
         return _desc;
      }
      
      public function get ownerCount() : int
      {
         return _SafeStr_4788;
      }
      
      public function get badgeRarityId() : int
      {
         return _SafeStr_7592;
      }
      
      public function get isInUse() : Boolean
      {
         return _SafeStr_8039;
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_7496;
      }
      
      public function get window() : _SafeCls_1828
      {
         if(!_SafeStr_4755)
         {
            initWindow();
         }
         return _window;
      }
      
      private function initWindow() : void
      {
         _window = _SafeStr_7442.clone() as _SafeCls_1828;
         _SafeCls_2654(_SafeCls_2270(_window.findChildByName("badge")).widget).badgeId = badgeId;
         _window.findChildByName("badge").visible = true;
         _SafeStr_5584 = _window.findChildByTag("BG_COLOR");
         _SafeStr_4755 = true;
         _window.procedure = itemEventProc;
      }
      
      private function itemEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:String = param1.type;
         if("WME_CLICK" === _loc3_)
         {
            _SafeStr_4570.setBadgeSelected(this.badgeId);
         }
      }
      
      public function set isInUse(param1:Boolean) : void
      {
         _SafeStr_8039 = param1;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_7496 = param1;
         if(_SafeStr_5584 == null || _window == null)
         {
            return;
         }
         _SafeStr_5584.color = _isUnseen ? 10275685 : 13421772;
         _window.findChildByName("outline").visible = param1;
      }
      
      public function set isUnseen(param1:Boolean) : void
      {
         if(_isUnseen != param1)
         {
            _isUnseen = param1;
            this.isSelected = _SafeStr_7496;
         }
      }
      
      public function updateMetadata(param1:int, param2:int) : void
      {
         _SafeStr_4788 = param1;
         _SafeStr_7592 = param2;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_4788 = "_-G2t"
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_5584 = "_-q1Q"
 * @identifier _SafeStr_7442 = "_-J2Z"
 * @identifier _SafeStr_7496 = "_-Sx"
 * @identifier _SafeStr_7592 = "_-tc"
 * @identifier _SafeStr_8039 = "_-b1u"
 */
