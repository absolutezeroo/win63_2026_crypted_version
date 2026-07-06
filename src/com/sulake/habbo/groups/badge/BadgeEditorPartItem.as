package com.sulake.habbo.groups.badge
{
   import _SafePkg_1731._SafeCls_2699;
   import _SafePkg_1731._SafeCls_3106;
   import com.sulake.core.assets.IResourceManager;
   import com.sulake.core.assets._SafeCls_3338;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.groups.HabboGroupsManager;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   
   public class BadgeEditorPartItem implements _SafeCls_47, _SafeCls_3338
   {
      
      public static var BASE_PART:int = 0;
      
      public static var LAYER_PART:int = 1;
      
      public static var IMAGE_WIDTH:Number = 39;
      
      public static var IMAGE_HEIGHT:Number = 39;
      
      public static var CELL_WIDTH:Number = 13;
      
      public static var CELL_HEIGHT:Number = 13;
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _SafeStr_4839:BadgeSelectPartCtrl;
      
      private var _SafeStr_7780:int;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_8485:String;
      
      private var _disposed:Boolean;
      
      private var _fileName:String;
      
      private var _maskFileName:String;
      
      private var _SafeStr_4582:BitmapData;
      
      private var _SafeStr_4905:BitmapData;
      
      private var _composite:BitmapData;
      
      private var _SafeStr_5114:ColorTransform = new ColorTransform(1,1,1);
      
      private var _SafeStr_8448:Boolean = false;
      
      private var _isLoaded:Boolean = false;
      
      private var _SafeStr_7631:Boolean = false;
      
      public function BadgeEditorPartItem(param1:HabboGroupsManager, param2:BadgeSelectPartCtrl, param3:int, param4:int, param5:_SafeCls_3106 = null)
      {
         super();
         _SafeStr_7780 = param3;
         _SafeStr_4571 = param1;
         _SafeStr_4839 = param2;
         _SafeStr_4778 = param4;
         _SafeStr_8485 = _SafeStr_4571.getProperty("image.library.badgepart.url");
         _composite = new BitmapData(IMAGE_WIDTH,IMAGE_HEIGHT);
         if(param5 == null)
         {
            _isLoaded = true;
            _SafeStr_7631 = true;
            _SafeStr_4582 = _SafeStr_4571.getButtonImage("badge_part_empty");
         }
         else
         {
            _fileName = param5.fileName.replace(".gif","").replace(".png","");
            _maskFileName = param5.maskFileName.replace(".gif","").replace(".png","");
            _SafeStr_8448 = _maskFileName.length > 0;
            _composite = new BitmapData(IMAGE_WIDTH,IMAGE_HEIGHT);
            _fileName = _SafeStr_8485 + "badgepart_" + _fileName + ".png";
            _maskFileName = _SafeStr_8485 + "badgepart_" + _maskFileName + ".png";
            _SafeStr_4571.windowManager.resourceManager.retrieveAsset(_fileName,this);
            _SafeStr_4571.windowManager.resourceManager.retrieveAsset(_maskFileName,this);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get partIndex() : int
      {
         return _SafeStr_7780;
      }
      
      public function receiveAsset(param1:_SafeCls_1742, param2:String) : void
      {
         var _loc3_:IResourceManager = _SafeStr_4571.windowManager.resourceManager;
         if(_loc3_.isSameAsset(_fileName,param2))
         {
            _SafeStr_4582 = param1.content as BitmapData;
         }
         if(_loc3_.isSameAsset(_maskFileName,param2))
         {
            _SafeStr_4905 = param1.content as BitmapData;
         }
         checkIsImageLoaded();
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_4582)
            {
               _SafeStr_4582.dispose();
               _SafeStr_4582 = null;
            }
            if(_SafeStr_4905)
            {
               _SafeStr_4905.dispose();
               _SafeStr_4905 = null;
            }
            if(_composite)
            {
               _composite.dispose();
               _composite = null;
            }
            _fileName = null;
            _maskFileName = null;
            _SafeStr_5114 = null;
            _SafeStr_4839 = null;
            _SafeStr_4571 = null;
            _disposed = true;
         }
      }
      
      private function checkIsImageLoaded() : void
      {
         if(_SafeStr_4582 == null)
         {
            return;
         }
         if(_SafeStr_8448 && _SafeStr_4905 == null)
         {
            return;
         }
         _isLoaded = true;
         if(_SafeStr_4778 == BASE_PART)
         {
            _SafeStr_4839.onBaseImageLoaded(this);
         }
         else
         {
            _SafeStr_4839.onLayerImageLoaded(this);
         }
      }
      
      public function getComposite(param1:BadgeLayerOptions) : BitmapData
      {
         if(!_isLoaded)
         {
            return null;
         }
         if(_SafeStr_7631)
         {
            return _SafeStr_4582;
         }
         var _loc2_:_SafeCls_2699 = _SafeStr_4571.guildEditorData.badgeColors[param1.colorIndex] as _SafeCls_2699;
         _SafeStr_5114.redMultiplier = _loc2_.red / 255;
         _SafeStr_5114.greenMultiplier = _loc2_.green / 255;
         _SafeStr_5114.blueMultiplier = _loc2_.blue / 255;
         var _loc3_:Point = getPosition(param1);
         _composite.dispose();
         _composite = new BitmapData(IMAGE_WIDTH,IMAGE_HEIGHT,true,0);
         _composite.copyPixels(_SafeStr_4582,_SafeStr_4582.rect,_loc3_);
         _composite.colorTransform(_composite.rect,_SafeStr_5114);
         if(_SafeStr_8448)
         {
            _composite.copyPixels(_SafeStr_4905,_SafeStr_4905.rect,_loc3_,null,null,true);
         }
         return _composite;
      }
      
      private function getPosition(param1:BadgeLayerOptions) : Point
      {
         var _loc2_:Number = CELL_WIDTH * param1.gridX + CELL_WIDTH / 2 - _SafeStr_4582.width / 2;
         var _loc3_:Number = CELL_HEIGHT * param1.gridY + CELL_HEIGHT / 2 - _SafeStr_4582.height / 2;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ + _SafeStr_4582.width > IMAGE_WIDTH)
         {
            _loc2_ = IMAGE_WIDTH - _SafeStr_4582.width;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         if(_loc3_ + _SafeStr_4582.height > IMAGE_HEIGHT)
         {
            _loc3_ = IMAGE_HEIGHT - _SafeStr_4582.height;
         }
         return new Point(Math.floor(_loc2_),Math.floor(_loc3_));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_2699 = "_-Q2D"
 * @identifier _SafeCls_3106 = "_-t6"
 * @identifier _SafeCls_3338 = "_-Kq"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4839 = "_-N5"
 * @identifier _SafeStr_4905 = "_-6O"
 * @identifier _SafeStr_5114 = "_-eC"
 * @identifier _SafeStr_7631 = "_-uh"
 * @identifier _SafeStr_7780 = "_-N1Z"
 * @identifier _SafeStr_8448 = "_-81S"
 * @identifier _SafeStr_8485 = "_-V1W"
 */
