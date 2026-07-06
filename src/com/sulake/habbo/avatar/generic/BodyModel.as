package com.sulake.habbo.avatar.generic
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.avatar.common.AvatarEditorGridColorItem;
   import com.sulake.habbo.avatar.common.AvatarEditorGridPartItem;
   import com.sulake.habbo.avatar.common.CategoryBaseModel;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   
   public class BodyModel extends CategoryBaseModel implements _SafeCls_2660, _SafeCls_67
   {
      
      public function BodyModel(param1:HabboAvatarEditor)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         initCategory("hd");
         _SafeStr_4755 = true;
         if(!_SafeStr_4550)
         {
            _SafeStr_4550 = new BodyView(this);
            if(_SafeStr_4550)
            {
               _SafeStr_4550.init();
            }
         }
      }
      
      override public function switchCategory(param1:String = "") : void
      {
         _SafeStr_4550.switchCategory(param1);
      }
      
      override public function selectColor(param1:String, param2:int, param3:int) : void
      {
         var _loc4_:CategoryData = _categories[param1];
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_.selectColorIndex(param2,param3);
         var _loc5_:AvatarEditorGridColorItem = _loc4_.getSelectedColor(param3);
         if(_loc5_.isDisabledForWearing)
         {
            _SafeStr_4593.openHabboClubAdWindow();
            return;
         }
         _SafeStr_4593.figureData.savePartSetColourId(param1,_loc4_.getSelectedColorIds(),true);
         updateSelectionsFromFigure("hd");
      }
      
      override protected function updateSelectionsFromFigure(param1:String) : void
      {
         var _loc2_:CategoryData = getFaceCategoryData();
         if(!_loc2_)
         {
            return;
         }
         updateIconImage(_loc2_);
      }
      
      private function getFaceCategoryData() : CategoryData
      {
         if(!_categories)
         {
            return null;
         }
         var _loc1_:CategoryData = _categories["hd"];
         if(_loc1_ == null)
         {
            return null;
         }
         var _loc3_:int = _SafeStr_4593.figureData.getPartSetId("hd");
         var _loc2_:Array = _SafeStr_4593.figureData.getColourIds("hd");
         _loc1_.selectPartId(_loc3_);
         _loc1_.selectColorIds(_loc2_);
         return _loc1_;
      }
      
      private function updateIconImage(param1:CategoryData, param2:String = null) : void
      {
         var _loc5_:String = null;
         var _loc4_:_SafeCls_1793 = null;
         for each(var _loc3_ in param1.parts)
         {
            if(_loc3_.partSet)
            {
               _loc5_ = _SafeStr_4593.figureData.getFigureStringWithFace(_loc3_.id);
               if(param2 == null || param2 == _loc5_)
               {
                  _loc4_ = _SafeStr_4593.manager.avatarRenderManager.createAvatarImage(_loc5_,"h",null,this);
                  _loc3_.iconImage = _loc4_.getCroppedImage("head");
                  _loc4_.dispose();
               }
            }
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc2_:CategoryData = getFaceCategoryData();
         if(!_loc2_)
         {
            return;
         }
         updateIconImage(_loc2_,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4755 = "_-827"
 */
