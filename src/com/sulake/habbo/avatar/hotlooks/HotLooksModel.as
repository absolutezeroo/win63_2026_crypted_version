package com.sulake.habbo.avatar.hotlooks
{
   import _SafePkg_2813._SafeCls_2812;
   import _SafePkg_2813._SafeCls_4357;
   import _SafePkg_2573._SafeCls_2572;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   import com.sulake.habbo.avatar.wardrobe.*;
   import flash.utils.Dictionary;
   
   public class HotLooksModel extends CategoryBaseModel implements _SafeCls_2660
   {
      
      public static const CATEGORY_HOT_LOOKS:String = "hot_looks";
      
      public static const CATEGORY_MY_LOOKS:String = "my_looks";
      
      private static const MAXIMUM_HOT_LOOKS:int = 20;
      
      private var _SafeStr_5498:Dictionary;
      
      private var _SafeStr_6762:_SafeCls_2812;
      
      public function HotLooksModel(param1:HabboAvatarEditor)
      {
         super(param1);
         _SafeStr_5498 = new Dictionary();
         _SafeStr_5498["M"] = [];
         _SafeStr_5498["F"] = [];
         _SafeStr_5498["M.index"] = 0;
         _SafeStr_5498["F.index"] = 0;
         requestHotLooks(param1);
      }
      
      private function requestHotLooks(param1:HabboAvatarEditor) : void
      {
         if(param1.manager.communication)
         {
            _SafeStr_6762 = new _SafeCls_2812(onHotLooksMessage);
            param1.manager.communication.addHabboConnectionMessageEvent(_SafeStr_6762);
            param1.manager.communication.connection.send(new _SafeCls_2572(20));
         }
      }
      
      private function onHotLooksMessage(param1:_SafeCls_2812) : void
      {
         for each(var _loc2_ in param1.getParser().hotLooks)
         {
            (_SafeStr_5498[_loc2_.gender.toUpperCase()] as Array).push(new Outfit(_SafeStr_4593,_loc2_.figureString,_loc2_.gender));
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_6762)
         {
            if(controller && controller.manager && controller.manager.communication)
            {
               controller.manager.communication.removeHabboConnectionMessageEvent(_SafeStr_6762);
            }
            _SafeStr_6762 = null;
         }
         _SafeStr_5498 = null;
      }
      
      override protected function init() : void
      {
         if(!_SafeStr_4550)
         {
            _SafeStr_4550 = new HotLooksView(this);
         }
         _SafeStr_4550.init();
         _SafeStr_4755 = true;
      }
      
      public function selectHotLook(param1:int) : void
      {
         var _loc2_:Array = _SafeStr_5498[_SafeStr_4593.gender];
         var _loc3_:Outfit = _loc2_[param1];
         if(_loc3_ != null)
         {
            if(_loc3_.figure == "")
            {
               return;
            }
            _SafeStr_4593.loadAvatarInEditor(_loc3_.figure,_loc3_.gender,_SafeStr_4593.clubMemberLevel);
         }
      }
      
      public function get hotLooks() : Array
      {
         return _SafeStr_5498[_SafeStr_4593.gender];
      }
      
      override public function switchCategory(param1:String = "") : void
      {
      }
      
      override public function getCategoryData(param1:String) : CategoryData
      {
         return null;
      }
      
      override public function selectPart(param1:String, param2:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2572 = "_-o11"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeCls_2812 = "_-Z2x"
 * @identifier _SafeCls_4357 = "_-a2f"
 * @identifier _SafePkg_2573 = "_-R1Q"
 * @identifier _SafePkg_2813 = "_-02V"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_5498 = "_-12a"
 * @identifier _SafeStr_6762 = "_-W2d"
 */
