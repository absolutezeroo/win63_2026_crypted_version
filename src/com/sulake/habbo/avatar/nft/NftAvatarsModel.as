package com.sulake.habbo.avatar.nft
{
   import _SafePkg_1858.GetUserNftWardrobeMessageComposer;
   import _SafePkg_3525.NftWardrobeItem;
   import _SafePkg_3435._SafeCls_3924;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   import com.sulake.habbo.avatar.wardrobe.NftOutfit;
   
   public class NftAvatarsModel extends CategoryBaseModel implements _SafeCls_2660
   {
      
      private var _nftAvatars:Array;
      
      private var _SafeStr_6890:_SafeCls_3924;
      
      private var _SafeStr_8908:NftWardrobeParamView;
      
      private var _selectedNftOutfit:NftOutfit;
      
      public function NftAvatarsModel(param1:HabboAvatarEditor)
      {
         super(param1);
         _nftAvatars = [];
         requestNftAvatars(param1);
      }
      
      private function requestNftAvatars(param1:HabboAvatarEditor) : void
      {
         if(param1.manager.communication)
         {
            _SafeStr_6890 = new _SafeCls_3924(onUserNftWardrobeMessage);
            param1.manager.communication.addHabboConnectionMessageEvent(_SafeStr_6890);
            param1.manager.communication.connection.send(new GetUserNftWardrobeMessageComposer());
         }
      }
      
      private function onUserNftWardrobeMessage(param1:_SafeCls_3924) : void
      {
         for each(var _loc2_ in param1.getParser().nftAvatars)
         {
            _nftAvatars.push(new NftOutfit(_SafeStr_4593,_loc2_.id,_loc2_.figureString,_loc2_.gender,_loc2_.tokenId,_loc2_.contractKey));
         }
      }
      
      override public function dispose() : void
      {
         if(controller && _SafeStr_6890)
         {
            controller.manager.communication.removeHabboConnectionMessageEvent(_SafeStr_6890);
            _SafeStr_6890 = null;
         }
         _nftAvatars = null;
         super.dispose();
      }
      
      override protected function init() : void
      {
         if(!_SafeStr_4550)
         {
            _SafeStr_4550 = new NftAvatarsView(this);
            _SafeStr_8908 = new NftWardrobeParamView(this);
         }
         _SafeStr_4550.init();
         _SafeStr_4755 = true;
      }
      
      public function selectNftAvatar(param1:int) : void
      {
         var _loc2_:NftOutfit = _nftAvatars[param1];
         if(_loc2_ != null)
         {
            if(_loc2_.figure == "")
            {
               return;
            }
            _SafeStr_4593.setNftOutfit(_loc2_);
            _SafeStr_4593.loadAvatarInEditor(_loc2_.figure,_loc2_.gender,_SafeStr_4593.clubMemberLevel);
         }
         if(_selectedNftOutfit != null)
         {
            _selectedNftOutfit.view.toggleActive(false);
         }
         _selectedNftOutfit = _loc2_;
         if(_selectedNftOutfit != null)
         {
            _selectedNftOutfit.view.toggleActive(true);
         }
         _SafeStr_8908.updateView(_loc2_);
      }
      
      public function getNftAvatarByTokenId(param1:String) : NftOutfit
      {
         var _loc3_:* = 0;
         var _loc2_:NftOutfit = null;
         _loc3_ = 0;
         while(_loc3_ < _nftAvatars.length)
         {
            _loc2_ = _nftAvatars[_loc3_];
            if(_loc2_.tokenId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get nftAvatars() : Array
      {
         return _nftAvatars;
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
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeCls_3924 = "_-Zp"
 * @identifier _SafePkg_1858 = "_-12N"
 * @identifier _SafePkg_3435 = "_-r16"
 * @identifier _SafePkg_3525 = "_-GI"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_6890 = "_-44"
 * @identifier _SafeStr_8908 = "_-t1p"
 */
