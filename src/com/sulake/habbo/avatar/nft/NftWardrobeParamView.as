package com.sulake.habbo.avatar.nft
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.avatar.wardrobe.NftOutfit;
   
   public class NftWardrobeParamView implements _SafeCls_47
   {
      
      private var _SafeStr_4570:NftAvatarsModel;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_8523:ITextWindow;
      
      public function NftWardrobeParamView(param1:NftAvatarsModel)
      {
         super();
         _SafeStr_4570 = param1;
         _container = param1.controller.view.collectiblesAvatarInfoContainer;
         _SafeStr_8523 = _container.findChildByName("avatar_info_text") as ITextWindow;
         updateView(null);
      }
      
      public function dispose() : void
      {
         _SafeStr_4570 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4570 == null;
      }
      
      public function updateView(param1:NftOutfit) : void
      {
         if(param1 == null)
         {
            _container.visible = false;
         }
         else
         {
            _SafeStr_8523.text = getLocalizedCollectionName(param1.contractKey) + " #" + param1.id;
            _SafeStr_8523.textColor = getCollectionTextColor(param1.contractKey);
            _container.visible = true;
         }
      }
      
      private function getLocalizedCollectionName(param1:String) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case "habbo:avatar":
               _loc2_ = "wardrobe.token.avatar.name";
               break;
            case "habbo:clothes":
               _loc2_ = "wardrobe.token.clothing.name";
               break;
            case "habbo:avatar_genesis":
               _loc2_ = "wardrobe.token.crafted_avatar.name";
               break;
            default:
               return null;
         }
         return _SafeStr_4570.controller.manager.localization.getLocalization(_loc2_);
      }
      
      private function getCollectionTextColor(param1:String) : int
      {
         switch(param1)
         {
            case "habbo:avatar":
               return 4294936611;
            case "habbo:clothes":
               return 4289965509;
            case "habbo:avatar_genesis":
               return 4279945953;
            default:
               return 4294967295;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_8523 = "_-zu"
 */
