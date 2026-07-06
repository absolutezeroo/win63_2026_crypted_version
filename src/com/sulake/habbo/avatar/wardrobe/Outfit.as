package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.IOutfit;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import flash.display.BitmapData;
   
   public class Outfit implements IOutfit, _SafeCls_67
   {
      
      private var _SafeStr_4593:HabboAvatarEditor;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_4550:OutfitView;
      
      private var _SafeStr_5769:Boolean;
      
      public function Outfit(param1:HabboAvatarEditor, param2:String, param3:String)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_4550 = new OutfitView(param1.manager.windowManager,param1.manager.assets,param2 != "");
         switch(param3)
         {
            case "M":
            case "m":
            case "M":
               param3 = "M";
               break;
            case "F":
            case "f":
            case "F":
               param3 = "F";
         }
         _SafeStr_5551 = param2;
         _SafeStr_4645 = param3;
         update();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _SafeStr_5551 = null;
         _SafeStr_4645 = null;
         _SafeStr_5769 = true;
         _SafeStr_4593 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function update() : void
      {
         var _loc1_:BitmapData = null;
         var _loc3_:Boolean = _SafeStr_4593.manager.getBoolean("zoom.enabled");
         var _loc2_:_SafeCls_1793 = _SafeStr_4593.manager.avatarRenderManager.createAvatarImage(figure,_loc3_ ? "h" : "sh",_SafeStr_4645,this);
         if(_loc2_)
         {
            _loc2_.setDirection("full",4);
            _loc1_ = _loc2_.getImage("full",true,_loc3_ ? 0.5 : 1);
            if(_SafeStr_4550 && _loc1_)
            {
               _SafeStr_4550.update(_loc1_);
            }
            _loc2_.dispose();
         }
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get view() : OutfitView
      {
         return _SafeStr_4550;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         update();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5769 = "_-P3"
 */
